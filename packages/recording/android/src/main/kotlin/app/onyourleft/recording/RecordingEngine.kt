package app.onyourleft.recording

import android.content.Context
import android.os.Handler
import android.os.HandlerThread
import android.os.SystemClock
import java.util.TimeZone
import java.util.UUID
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit

internal const val HEADER_UPDATE_INTERVAL_MS = 5000L

/**
 * Single-writer recording state machine. GPS filtering and SQLite work run on
 * [writer], never on the Android main thread.
 */
internal class RecordingEngine(private val context: Context) {
    private val writerThread = HandlerThread("oyl-db").also { it.start() }
    private val writer = Handler(writerThread.looper)

    private var store: ActivityStore? = null
    private var gps: GpsClient? = null
    private var filter: GpsFilter? = null
    private var header: ActivityHeader? = null
    private var lastSample: StoredSample? = null
    private var status: SessionStatus = SessionStatus.IDLE
    private var movingAnchorElapsedMs: Long = 0
    private var frozenMovingMs: Long = 0
    private var lastHeaderWriteElapsedMs: Long = 0

    private val headerTick = object : Runnable {
        override fun run() {
            if (status == SessionStatus.RECORDING) {
                persistHeader(force = false)
                emitSnapshot()
                writer.postDelayed(this, HEADER_UPDATE_INTERVAL_MS)
            }
        }
    }

    fun <T> call(block: RecordingEngine.() -> T): T {
        if (Thread.currentThread() == writerThread) {
            return block()
        }
        val latch = CountDownLatch(1)
        var value: T? = null
        var error: Exception? = null
        writer.post {
            try {
                value = block()
            } catch (caught: Exception) {
                error = caught
            } finally {
                latch.countDown()
            }
        }
        if (!latch.await(15, TimeUnit.SECONDS)) {
            throw RecordingFault("storage", "Recording writer timed out.")
        }
        error?.let { throw it }
        @Suppress("UNCHECKED_CAST")
        return value as T
    }

    fun cachedSnapshot(): Map<String, Any?> = RecordingRuntime.lastSnapshot

    fun start(type: ActivityKind): Map<String, Any?> {
        RecordingPermissions.requireFineLocation(context)
        if (status.isActive) {
            throw RecordingFault("session_active", "A session is already active.")
        }
        val db = openStore()
        if (db.findInProgress() != null) {
            throw RecordingFault("session_active", "A session is already active.")
        }
        val now = System.currentTimeMillis()
        val id = UUID.randomUUID().toString()
        db.insertRecording(id, type, now, TimeZone.getDefault().id)
        header = db.findInProgress()
        lastSample = null
        filter = GpsFilter(type)
        status = SessionStatus.RECORDING
        frozenMovingMs = 0
        movingAnchorElapsedMs = SystemClock.elapsedRealtime()
        lastHeaderWriteElapsedMs = movingAnchorElapsedMs
        startGps()
        scheduleHeaderTicks()
        persistHeader(force = true)
        return emitSnapshot()
    }

    fun pause(): Map<String, Any?> {
        requireStatus(SessionStatus.RECORDING)
        stopGps()
        frozenMovingMs = currentMovingMs()
        val now = System.currentTimeMillis()
        val db = requireStore()
        val current = requireHeader()
        db.insertOpenPause(current.id, now)
        status = SessionStatus.PAUSED
        header = current.copy(
            status = SessionStatus.PAUSED,
            movingDurationMs = frozenMovingMs,
            currentSegmentIndex = current.currentSegmentIndex,
        )
        persistHeader(force = true)
        return emitSnapshot()
    }

    fun resume(): Map<String, Any?> {
        requireStatus(SessionStatus.PAUSED)
        RecordingPermissions.requireFineLocation(context)
        val now = System.currentTimeMillis()
        val db = requireStore()
        val current = requireHeader()
        db.closeOpenPause(current.id, now)
        val nextSegment = current.currentSegmentIndex + 1
        status = SessionStatus.RECORDING
        movingAnchorElapsedMs = SystemClock.elapsedRealtime()
        header = current.copy(
            status = SessionStatus.RECORDING,
            currentSegmentIndex = nextSegment,
        )
        persistHeader(force = true)
        startGps()
        scheduleHeaderTicks()
        return emitSnapshot()
    }

    fun stop(): String {
        if (!status.isActive) {
            throw RecordingFault("invalid_state", "No active session to stop.")
        }
        status = SessionStatus.FINALIZING
        stopGps()
        writer.removeCallbacks(headerTick)
        val db = requireStore()
        val current = requireHeader()
        if (current.status == SessionStatus.PAUSED || hasOpenPause(db, current.id)) {
            db.closeOpenPause(current.id, System.currentTimeMillis())
        }
        val samples = db.listSamples(current.id)
        val pauses = db.listPauses(current.id)
        val heart = db.listHeartRates(current.id)
        val now = System.currentTimeMillis()
        val completed = recomputeHeader(
            activity = current.copy(status = SessionStatus.COMPLETED),
            samples = samples,
            pauses = pauses,
            heartRates = heart,
            nowEpochMs = now,
            endedAtEpochMs = now,
        )
        db.updateHeader(completed)
        db.checkpoint(truncate = false)
        val id = completed.id
        resetSession()
        emitSnapshot()
        return id
    }

    fun discard() {
        if (!status.isActive && header == null) {
            val existing = openStore().findInProgress()
                ?: throw RecordingFault("invalid_state", "No active session to discard.")
            header = existing
        }
        stopGps()
        writer.removeCallbacks(headerTick)
        val db = requireStore()
        val id = header?.id ?: db.findInProgress()?.id
            ?: throw RecordingFault("invalid_state", "No active session to discard.")
        db.deleteActivity(id)
        db.checkpoint(truncate = true)
        resetSession()
        emitSnapshot()
    }

    fun recover(): Map<String, Any?>? {
        // A live in-process session must keep RECORDING/PAUSED. Convert a DB
        // RECORDING row to PAUSED only when reattaching after process death.
        if (status.isActive) {
            return currentSnapshot()
        }
        val db = openStore()
        val existing = db.findInProgress() ?: run {
            resetSession()
            emitSnapshot()
            return null
        }
        val samples = db.listSamples(existing.id)
        val pauses = db.listPauses(existing.id)
        lastSample = samples.lastOrNull()
        frozenMovingMs = lastSample?.movingElapsedMs ?: existing.movingDurationMs
        filter = GpsFilter(existing.type).also { gpsFilter ->
            val last = lastSample
            if (last != null) {
                gpsFilter.restore(
                    locked = true,
                    last = GpsFix(
                        timestampEpochMs = last.timestampEpochMs,
                        latitude = last.latitude,
                        longitude = last.longitude,
                        elapsedRealtimeNanos = last.elapsedRealtimeNanos,
                        altitudeMeters = last.altitudeMeters,
                        horizontalAccuracyMeters = last.horizontalAccuracyMeters,
                        verticalAccuracyMeters = last.verticalAccuracyMeters,
                        speedMps = last.speedMps,
                        bearingDeg = last.bearingDeg,
                    ),
                    currentElapsedRealtimeNanos = SystemClock.elapsedRealtimeNanos(),
                )
            }
        }
        val now = System.currentTimeMillis()
        if (existing.status == SessionStatus.RECORDING || pauses.none { it.resumedAtEpochMs == null }) {
            val pauseAt = lastKnownEpochMs(existing, lastSample)
            db.insertOpenPause(existing.id, pauseAt)
        }
        header = existing.copy(
            status = SessionStatus.PAUSED,
            movingDurationMs = frozenMovingMs,
            currentSegmentIndex = lastSample?.segmentIndex ?: existing.currentSegmentIndex,
        )
        status = SessionStatus.PAUSED
        stopGps()
        persistHeader(force = true)
        return emitSnapshot()
    }

    fun onFix(fix: GpsFix) {
        writer.post { handleFix(fix) }
    }

    fun currentSnapshot(): Map<String, Any?> = snapshotMap()

    fun shutdown() {
        writer.post {
            stopGps()
            writer.removeCallbacks(headerTick)
            store?.close()
            store = null
        }
        writerThread.quitSafely()
    }

    fun isActive(): Boolean = status.isActive

    private fun handleFix(fix: GpsFix) {
        if (status != SessionStatus.RECORDING) {
            return
        }
        val gpsFilter = filter ?: return
        val decision = gpsFilter.consider(fix)
        if (!decision.accepted) {
            emitSnapshot()
            return
        }
        val current = requireHeader()
        val moving = currentMovingMs(fix.elapsedRealtimeNanos)
        val sample = buildAcceptedSample(
            fix = fix,
            sequence = (lastSample?.sequence ?: -1) + 1,
            segmentIndex = current.currentSegmentIndex,
            movingElapsedMs = moving,
            previous = lastSample,
        )
        requireStore().insertSample(current.id, sample)
        lastSample = sample
        frozenMovingMs = moving
        persistHeader(force = false)
        emitSnapshot()
    }

    private fun persistHeader(force: Boolean) {
        val current = header ?: return
        val nowElapsed = SystemClock.elapsedRealtime()
        if (!force && nowElapsed - lastHeaderWriteElapsedMs < HEADER_UPDATE_INTERVAL_MS) {
            return
        }
        val now = System.currentTimeMillis()
        val moving = if (status == SessionStatus.PAUSED) frozenMovingMs else currentMovingMs()
        val db = requireStore()
        val pauses = db.listPauses(current.id)
        val updated = current.copy(
            status = status,
            elapsedDurationMs = (now - current.startedAtEpochMs).coerceAtLeast(0),
            movingDurationMs = moving,
            pausedDurationMs = pausedDurationFromIntervals(pauses, now),
            distanceMeters = lastSample?.cumulativeDistanceMeters ?: 0.0,
            avgPaceSecPerKm = averagePaceSecPerKm(
                moving,
                lastSample?.cumulativeDistanceMeters ?: 0.0,
            ),
            sampleCount = (lastSample?.sequence ?: -1) + 1,
            lastSampleSequence = lastSample?.sequence ?: -1,
            currentSegmentIndex = current.currentSegmentIndex,
            updatedAtEpochMs = now,
        )
        db.updateHeader(updated)
        header = updated
        lastHeaderWriteElapsedMs = nowElapsed
        RecordingRuntime.service?.refreshNotification()
    }

    private fun currentMovingMs(sampleElapsedNanos: Long? = null): Long {
        if (status != SessionStatus.RECORDING) {
            return frozenMovingMs
        }
        val nowElapsed = sampleElapsedNanos?.div(1_000_000) ?: SystemClock.elapsedRealtime()
        val delta = (nowElapsed - movingAnchorElapsedMs).coerceAtLeast(0)
        return frozenMovingMs + delta
    }

    private fun startGps() {
        if (gps == null) {
            gps = GpsClient(context) { fix -> onFix(fix) }
        }
        gps?.start()
    }

    private fun stopGps() {
        gps?.stop()
    }

    private fun scheduleHeaderTicks() {
        writer.removeCallbacks(headerTick)
        writer.postDelayed(headerTick, HEADER_UPDATE_INTERVAL_MS)
    }

    private fun emitSnapshot(): Map<String, Any?> {
        val snapshot = snapshotMap()
        RecordingRuntime.emit(snapshot)
        RecordingRuntime.service?.refreshNotification()
        return snapshot
    }

    private fun snapshotMap(): Map<String, Any?> {
        if (status == SessionStatus.IDLE) {
            return idleSnapshot()
        }
        val moving = if (status == SessionStatus.PAUSED) frozenMovingMs else currentMovingMs()
        return sessionSnapshot(
            status = status,
            header = header,
            movingDurationMs = moving,
            distanceMeters = lastSample?.cumulativeDistanceMeters ?: 0.0,
            gpsLocked = filter?.isLocked == true,
            latest = lastSample,
        )
    }

    private fun openStore(): ActivityStore {
        store?.let { return it }
        val opened = ActivityStore.open(context)
        store = opened
        return opened
    }

    private fun requireStore(): ActivityStore {
        return store ?: throw RecordingFault("storage", "Database is not open.")
    }

    private fun requireHeader(): ActivityHeader {
        return header ?: throw RecordingFault("invalid_state", "No active session.")
    }

    private fun requireStatus(expected: SessionStatus) {
        if (status != expected) {
            throw RecordingFault("invalid_state", "Session is ${status.storage}.")
        }
    }

    private fun resetSession() {
        header = null
        lastSample = null
        filter = null
        status = SessionStatus.IDLE
        frozenMovingMs = 0
        movingAnchorElapsedMs = 0
    }

    private fun hasOpenPause(db: ActivityStore, activityId: String): Boolean {
        return db.listPauses(activityId).any { it.resumedAtEpochMs == null }
    }

    private fun lastKnownEpochMs(header: ActivityHeader, sample: StoredSample?): Long {
        val sampleTime = sample?.timestampEpochMs ?: header.startedAtEpochMs
        return maxOf(header.updatedAtEpochMs, sampleTime, header.startedAtEpochMs)
    }
}
