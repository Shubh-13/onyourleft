package app.onyourleft.recording

import android.content.Context
import java.io.File

internal const val ACTIVITY_SCHEMA_VERSION = 1
internal const val ACTIVITY_DB_NAME = "activity.db"

/** SQLite writer for the recording service. Same file and names as Drift. */
internal class ActivityStore(private val db: SqliteConnection) {
    fun close() = db.close()

    fun userVersion(): Int {
        val row = db.queryOne("PRAGMA user_version")
        return row?.long("user_version")?.toInt() ?: 0
    }

    fun requireSchema() {
        val version = userVersion()
        if (version != ACTIVITY_SCHEMA_VERSION) {
            throw RecordingFault(
                "schema_mismatch",
                "activity.db user_version is $version, expected $ACTIVITY_SCHEMA_VERSION.",
            )
        }
    }

    fun findInProgress(): ActivityHeader? {
        return db.queryOne(
            """
            SELECT * FROM activities
            WHERE status IN ('RECORDING', 'PAUSED')
            LIMIT 1
            """.trimIndent(),
        )?.toHeader()
    }

    fun insertRecording(
        id: String,
        type: ActivityKind,
        startedAtEpochMs: Long,
        timeZoneId: String,
    ) {
        db.execute(
            """
            INSERT INTO activities (
              "id", "type", "status", "startedAtEpochMs", "endedAtEpochMs",
              "startedTimeZoneId", "elapsedDurationMs", "movingDurationMs",
              "pausedDurationMs", "distanceMeters", "avgPaceSecPerKm",
              "elevationGainMeters", "elevationLossMeters", "avgHeartRateBpm",
              "maxHeartRateBpm", "hasElevationData", "hasHeartRateData",
              "sampleCount", "lastSampleSequence", "currentSegmentIndex",
              "updatedAtEpochMs"
            ) VALUES (?, ?, 'RECORDING', ?, NULL, ?, 0, 0, 0, 0, NULL, NULL, NULL,
              NULL, NULL, 0, 0, 0, -1, 0, ?)
            """.trimIndent(),
        ) { stmt ->
            stmt.bindText(1, id)
            stmt.bindText(2, type.storage)
            stmt.bindLong(3, startedAtEpochMs)
            stmt.bindText(4, timeZoneId)
            stmt.bindLong(5, startedAtEpochMs)
        }
    }

    fun insertSample(activityId: String, sample: StoredSample) {
        db.execute(
            """
            INSERT INTO location_samples (
              "activityId", "sequence", "segmentIndex", "timestampEpochMs",
              "elapsedRealtimeNanos", "movingElapsedMs", "latitude", "longitude",
              "altitudeMeters", "horizontalAccuracyMeters", "verticalAccuracyMeters",
              "speedMps", "bearingDeg", "distanceDeltaMeters",
              "cumulativeDistanceMeters"
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """.trimIndent(),
        ) { stmt ->
            stmt.bindText(1, activityId)
            stmt.bindInt(2, sample.sequence)
            stmt.bindInt(3, sample.segmentIndex)
            stmt.bindLong(4, sample.timestampEpochMs)
            stmt.bindLong(5, sample.elapsedRealtimeNanos)
            stmt.bindLong(6, sample.movingElapsedMs)
            stmt.bindDouble(7, sample.latitude)
            stmt.bindDouble(8, sample.longitude)
            stmt.bindNullableDouble(9, sample.altitudeMeters)
            stmt.bindNullableDouble(10, sample.horizontalAccuracyMeters)
            stmt.bindNullableDouble(11, sample.verticalAccuracyMeters)
            stmt.bindNullableDouble(12, sample.speedMps)
            stmt.bindNullableDouble(13, sample.bearingDeg)
            stmt.bindDouble(14, sample.distanceDeltaMeters)
            stmt.bindDouble(15, sample.cumulativeDistanceMeters)
        }
    }

    fun updateHeader(header: ActivityHeader) {
        db.execute(
            """
            UPDATE activities SET
              "status" = ?,
              "endedAtEpochMs" = ?,
              "elapsedDurationMs" = ?,
              "movingDurationMs" = ?,
              "pausedDurationMs" = ?,
              "distanceMeters" = ?,
              "avgPaceSecPerKm" = ?,
              "elevationGainMeters" = ?,
              "elevationLossMeters" = ?,
              "avgHeartRateBpm" = ?,
              "maxHeartRateBpm" = ?,
              "hasElevationData" = ?,
              "hasHeartRateData" = ?,
              "sampleCount" = ?,
              "lastSampleSequence" = ?,
              "currentSegmentIndex" = ?,
              "updatedAtEpochMs" = ?
            WHERE "id" = ?
            """.trimIndent(),
        ) { stmt ->
            stmt.bindText(1, header.status.storage)
            stmt.bindNullableLong(2, header.endedAtEpochMs)
            stmt.bindLong(3, header.elapsedDurationMs)
            stmt.bindLong(4, header.movingDurationMs)
            stmt.bindLong(5, header.pausedDurationMs)
            stmt.bindDouble(6, header.distanceMeters)
            stmt.bindNullableDouble(7, header.avgPaceSecPerKm)
            stmt.bindNullableDouble(8, header.elevationGainMeters)
            stmt.bindNullableDouble(9, header.elevationLossMeters)
            stmt.bindNullableInt(10, header.avgHeartRateBpm)
            stmt.bindNullableInt(11, header.maxHeartRateBpm)
            stmt.bindInt(12, if (header.hasElevationData) 1 else 0)
            stmt.bindInt(13, if (header.hasHeartRateData) 1 else 0)
            stmt.bindInt(14, header.sampleCount)
            stmt.bindInt(15, header.lastSampleSequence)
            stmt.bindInt(16, header.currentSegmentIndex)
            stmt.bindLong(17, header.updatedAtEpochMs)
            stmt.bindText(18, header.id)
        }
    }

    fun insertOpenPause(activityId: String, pausedAtEpochMs: Long) {
        db.execute(
            """
            INSERT INTO pause_intervals ("activityId", "pausedAtEpochMs", "resumedAtEpochMs")
            VALUES (?, ?, NULL)
            """.trimIndent(),
        ) { stmt ->
            stmt.bindText(1, activityId)
            stmt.bindLong(2, pausedAtEpochMs)
        }
    }

    fun closeOpenPause(activityId: String, resumedAtEpochMs: Long) {
        db.execute(
            """
            UPDATE pause_intervals
            SET "resumedAtEpochMs" = ?
            WHERE "activityId" = ? AND "resumedAtEpochMs" IS NULL
            """.trimIndent(),
        ) { stmt ->
            stmt.bindLong(1, resumedAtEpochMs)
            stmt.bindText(2, activityId)
        }
    }

    fun listSamples(activityId: String): List<StoredSample> {
        return db.query(
            """
            SELECT * FROM location_samples
            WHERE "activityId" = ?
            ORDER BY "sequence" ASC
            """.trimIndent(),
        ) { it.bindText(1, activityId) }.map { it.toSample() }
    }

    fun listPauses(activityId: String): List<PauseRow> {
        return db.query(
            """
            SELECT * FROM pause_intervals
            WHERE "activityId" = ?
            ORDER BY "pausedAtEpochMs" ASC
            """.trimIndent(),
        ) { it.bindText(1, activityId) }.map {
            PauseRow(
                id = it.long("id"),
                pausedAtEpochMs = it.long("pausedAtEpochMs"),
                resumedAtEpochMs = it.longOrNull("resumedAtEpochMs"),
            )
        }
    }

    fun listHeartRates(activityId: String): List<Int> {
        return db.query(
            """
            SELECT "bpm" FROM heart_rate_samples
            WHERE "activityId" = ?
            ORDER BY "timestampEpochMs" ASC
            """.trimIndent(),
        ) { it.bindText(1, activityId) }.map { it.int("bpm") }
    }

    fun deleteActivity(id: String) {
        db.execute("DELETE FROM activities WHERE \"id\" = ?") { it.bindText(1, id) }
    }

    fun checkpoint(truncate: Boolean) {
        val mode = if (truncate) "TRUNCATE" else "FULL"
        db.exec("PRAGMA wal_checkpoint($mode)")
    }

    companion object {
        fun open(context: Context): ActivityStore {
            BundledSqlite.ensureLoaded(context)
            val file = context.getDatabasePath(ACTIVITY_DB_NAME)
            file.parentFile?.mkdirs()
            if (!file.exists()) {
                throw RecordingFault(
                    "schema_mismatch",
                    "activity.db is missing. Open Drift before recording.",
                )
            }
            val handle = BundledSqlite.nativeOpen(
                file.absolutePath,
                BundledSqlite.OPEN_READWRITE or BundledSqlite.OPEN_FULLMUTEX,
            )
            val connection = SqliteConnection(handle)
            try {
                connection.exec("PRAGMA journal_mode = WAL")
                connection.exec("PRAGMA foreign_keys = ON")
                connection.exec("PRAGMA busy_timeout = 5000")
                connection.exec("PRAGMA synchronous = NORMAL")
                val store = ActivityStore(connection)
                store.requireSchema()
                return store
            } catch (error: Exception) {
                connection.close()
                throw error
            }
        }
    }
}

private fun SqliteRow.toHeader(): ActivityHeader {
    val type = ActivityKind.fromStorage(string("type"))
        ?: throw RecordingFault("storage", "Unknown activity type")
    val status = when (string("status")) {
        "RECORDING" -> SessionStatus.RECORDING
        "PAUSED" -> SessionStatus.PAUSED
        "COMPLETED" -> SessionStatus.COMPLETED
        else -> throw RecordingFault("storage", "Unknown activity status")
    }
    return ActivityHeader(
        id = string("id"),
        type = type,
        status = status,
        startedAtEpochMs = long("startedAtEpochMs"),
        endedAtEpochMs = longOrNull("endedAtEpochMs"),
        startedTimeZoneId = string("startedTimeZoneId"),
        elapsedDurationMs = long("elapsedDurationMs"),
        movingDurationMs = long("movingDurationMs"),
        pausedDurationMs = long("pausedDurationMs"),
        distanceMeters = double("distanceMeters"),
        avgPaceSecPerKm = doubleOrNull("avgPaceSecPerKm"),
        elevationGainMeters = doubleOrNull("elevationGainMeters"),
        elevationLossMeters = doubleOrNull("elevationLossMeters"),
        avgHeartRateBpm = intOrNull("avgHeartRateBpm"),
        maxHeartRateBpm = intOrNull("maxHeartRateBpm"),
        hasElevationData = int("hasElevationData") != 0,
        hasHeartRateData = int("hasHeartRateData") != 0,
        sampleCount = int("sampleCount"),
        lastSampleSequence = int("lastSampleSequence"),
        currentSegmentIndex = int("currentSegmentIndex"),
        updatedAtEpochMs = long("updatedAtEpochMs"),
    )
}

private fun SqliteRow.toSample(): StoredSample {
    return StoredSample(
        sequence = int("sequence"),
        segmentIndex = int("segmentIndex"),
        timestampEpochMs = long("timestampEpochMs"),
        elapsedRealtimeNanos = long("elapsedRealtimeNanos"),
        movingElapsedMs = long("movingElapsedMs"),
        latitude = double("latitude"),
        longitude = double("longitude"),
        altitudeMeters = doubleOrNull("altitudeMeters"),
        horizontalAccuracyMeters = doubleOrNull("horizontalAccuracyMeters"),
        verticalAccuracyMeters = doubleOrNull("verticalAccuracyMeters"),
        speedMps = doubleOrNull("speedMps"),
        bearingDeg = doubleOrNull("bearingDeg"),
        distanceDeltaMeters = double("distanceDeltaMeters"),
        cumulativeDistanceMeters = double("cumulativeDistanceMeters"),
    )
}

internal fun activityDatabaseFile(context: Context): File {
    return context.getDatabasePath(ACTIVITY_DB_NAME)
}
