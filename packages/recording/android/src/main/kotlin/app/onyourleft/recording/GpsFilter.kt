package app.onyourleft.recording

internal const val GPS_LOCK_ACCURACY_METERS = 20.0
internal const val GPS_MAX_ACCURACY_METERS = 25.0
internal const val GPS_MAX_RUN_SPEED_MPS = 12.0
internal const val GPS_MAX_WALK_SPEED_MPS = 6.0
internal const val GPS_WARMUP_FIX_COUNT = 3
internal const val GPS_WARMUP_CLUSTER_METERS = 20.0

internal enum class GpsRejectReason {
    MOCK,
    INVALID,
    STALE,
    UNLOCKED,
    ACCURACY,
    SPEED,
}

internal data class GpsFilterDecision(
    val accepted: Boolean,
    val reason: GpsRejectReason? = null,
) {
    companion object {
        val ACCEPTED = GpsFilterDecision(true)
        fun rejected(reason: GpsRejectReason) = GpsFilterDecision(false, reason)
    }
}

/**
 * GPS-only sample filter. Rules match `packages/domain` GpsFilter.
 * Pause/resume keeps lock and last-accepted state so a short pause does not
 * force a new 20 m lock. The first lock waits for a short cluster of accurate
 * fixes so the start of a track does not follow GPS wander.
 */
internal class GpsFilter(private val activityType: ActivityKind) {
    var isLocked: Boolean = false
        private set
    var lastAccepted: GpsFix? = null
        private set
    private val warmup = ArrayList<GpsFix>(GPS_WARMUP_FIX_COUNT)

    /**
     * After reboot, a restored sample can carry a pre-reboot monotonic clock
     * that is ahead of the new boot clock. Until the next accepted fix, skip
     * the monotonic stale check and keep the wall-clock check.
     */
    private var ignorePreRebootMonotonicStale: Boolean = false

    private val maxImpliedSpeedMps: Double
        get() = if (activityType == ActivityKind.RUN) {
            GPS_MAX_RUN_SPEED_MPS
        } else {
            GPS_MAX_WALK_SPEED_MPS
        }

    fun reset() {
        isLocked = false
        lastAccepted = null
        warmup.clear()
        ignorePreRebootMonotonicStale = false
    }

    fun restore(
        locked: Boolean,
        last: GpsFix?,
        currentElapsedRealtimeNanos: Long? = null,
    ) {
        isLocked = locked
        lastAccepted = last
        warmup.clear()
        ignorePreRebootMonotonicStale =
            last != null &&
                currentElapsedRealtimeNanos != null &&
                last.elapsedRealtimeNanos > currentElapsedRealtimeNanos
    }

    fun consider(fix: GpsFix): GpsFilterDecision {
        if (fix.isMock) {
            return GpsFilterDecision.rejected(GpsRejectReason.MOCK)
        }
        if (!isValidFix(fix)) {
            return GpsFilterDecision.rejected(GpsRejectReason.INVALID)
        }
        if (isStale(fix)) {
            return GpsFilterDecision.rejected(GpsRejectReason.STALE)
        }

        val accuracy = fix.horizontalAccuracyMeters
        if (!isLocked) {
            if (accuracy == null || accuracy > GPS_LOCK_ACCURACY_METERS) {
                warmup.clear()
                return GpsFilterDecision.rejected(GpsRejectReason.UNLOCKED)
            }
            warmup.add(fix)
            if (warmup.size > GPS_WARMUP_FIX_COUNT) {
                warmup.removeAt(0)
            }
            if (!warmupClustered()) {
                return GpsFilterDecision.rejected(GpsRejectReason.UNLOCKED)
            }
            warmup.clear()
        } else if (accuracy == null || accuracy > GPS_MAX_ACCURACY_METERS) {
            return GpsFilterDecision.rejected(GpsRejectReason.ACCURACY)
        }

        val previous = lastAccepted
        if (previous != null) {
            val implied = impliedSpeedMps(previous, fix)
            if (implied > maxImpliedSpeedMps) {
                return GpsFilterDecision.rejected(GpsRejectReason.SPEED)
            }
        }

        isLocked = true
        lastAccepted = fix
        ignorePreRebootMonotonicStale = false
        return GpsFilterDecision.ACCEPTED
    }

    private fun warmupClustered(): Boolean {
        if (warmup.size < GPS_WARMUP_FIX_COUNT) {
            return false
        }
        for (i in warmup.indices) {
            for (j in i + 1 until warmup.size) {
                val distance = haversineMeters(
                    warmup[i].latitude,
                    warmup[i].longitude,
                    warmup[j].latitude,
                    warmup[j].longitude,
                )
                if (distance > GPS_WARMUP_CLUSTER_METERS) {
                    return false
                }
            }
        }
        return true
    }

    private fun isStale(fix: GpsFix): Boolean {
        val last = lastAccepted ?: warmup.lastOrNull() ?: return false
        if (fix.timestampEpochMs <= last.timestampEpochMs) {
            return true
        }
        if (!ignorePreRebootMonotonicStale &&
            fix.elapsedRealtimeNanos <= last.elapsedRealtimeNanos
        ) {
            return true
        }
        return false
    }
}

internal fun impliedSpeedMps(previous: GpsFix, current: GpsFix): Double {
    val distance = haversineMeters(
        previous.latitude,
        previous.longitude,
        current.latitude,
        current.longitude,
    )
    val dtSeconds = deltaSeconds(previous, current)
    if (dtSeconds <= 0) {
        return Double.POSITIVE_INFINITY
    }
    return distance / dtSeconds
}

private fun isValidFix(fix: GpsFix): Boolean {
    if (!fix.latitude.isFinite() || !fix.longitude.isFinite()) {
        return false
    }
    if (fix.latitude < -90 || fix.latitude > 90) {
        return false
    }
    if (fix.longitude < -180 || fix.longitude > 180) {
        return false
    }
    val accuracy = fix.horizontalAccuracyMeters
    if (accuracy != null && (!accuracy.isFinite() || accuracy < 0)) {
        return false
    }
    return true
}

private fun deltaSeconds(previous: GpsFix, current: GpsFix): Double {
    val nanos = current.elapsedRealtimeNanos - previous.elapsedRealtimeNanos
    if (nanos > 0) {
        return nanos / 1e9
    }
    val ms = current.timestampEpochMs - previous.timestampEpochMs
    return ms / 1000.0
}
