package app.onyourleft.recording

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class GpsFilterTest {
    @Test
    fun ignoresFixesUntilAccuracyLockAndWarmupCluster() {
        val filter = GpsFilter(ActivityKind.RUN)
        val unlocked = filter.consider(fix(timestampEpochMs = 1000, accuracy = 20.1))
        assertFalse(unlocked.accepted)
        assertEquals(GpsRejectReason.UNLOCKED, unlocked.reason)
        assertFalse(filter.isLocked)

        assertFalse(filter.consider(fix(timestampEpochMs = 2000, accuracy = 20.0)).accepted)
        assertFalse(filter.consider(fix(timestampEpochMs = 3000, accuracy = 20.0)).accepted)
        assertFalse(filter.isLocked)

        val locked = filter.consider(fix(timestampEpochMs = 4000, accuracy = 20.0))
        assertTrue(locked.accepted)
        assertTrue(filter.isLocked)
    }

    @Test
    fun warmupRejectsWanderingFixesBeforeLock() {
        val filter = GpsFilter(ActivityKind.RUN)
        assertFalse(filter.consider(fix(timestampEpochMs = 1000, accuracy = 8.0)).accepted)
        assertFalse(
            filter.consider(
                fix(timestampEpochMs = 2000, latitude = 12.9704, accuracy = 8.0),
            ).accepted,
        )
        assertFalse(filter.isLocked)
        lock(filter, startMs = 3000)
        assertTrue(filter.isLocked)
    }

    @Test
    fun afterLockRejectsAccuracyAbove25AndAccepts25() {
        val filter = GpsFilter(ActivityKind.RUN)
        lock(filter)

        val rejected = filter.consider(
            fix(timestampEpochMs = 5000, latitude = 12.97001, accuracy = 25.1),
        )
        assertFalse(rejected.accepted)
        assertEquals(GpsRejectReason.ACCURACY, rejected.reason)

        val accepted = filter.consider(
            fix(timestampEpochMs = 6000, latitude = 12.97001, accuracy = 25.0),
        )
        assertTrue(accepted.accepted)
    }

    @Test
    fun nullAccuracyCannotLockAndIsRejectedAfterLock() {
        val filter = GpsFilter(ActivityKind.RUN)
        val unlocked = filter.consider(fix(timestampEpochMs = 1000, accuracy = null))
        assertEquals(GpsRejectReason.UNLOCKED, unlocked.reason)

        lock(filter, startMs = 2000)
        val afterLock = filter.consider(
            fix(timestampEpochMs = 5000, latitude = 12.97001, accuracy = null),
        )
        assertEquals(GpsRejectReason.ACCURACY, afterLock.reason)
    }

    @Test
    fun rejectsImpliedSpeedAboveRunAndWalkCeilings() {
        val run = GpsFilter(ActivityKind.RUN)
        lock(run, latitude = 0.0, longitude = 0.0, accuracy = 5.0)
        val runJump = run.consider(
            fix(timestampEpochMs = 4000, latitude = 0.001, longitude = 0.0, accuracy = 5.0),
        )
        assertEquals(GpsRejectReason.SPEED, runJump.reason)

        val walk = GpsFilter(ActivityKind.WALK)
        lock(walk, latitude = 0.0, longitude = 0.0, accuracy = 5.0)
        val walkJump = walk.consider(
            fix(timestampEpochMs = 4000, latitude = 0.000075, longitude = 0.0, accuracy = 5.0),
        )
        assertEquals(GpsRejectReason.SPEED, walkJump.reason)
    }

    @Test
    fun dropsMockAndStaleFixes() {
        val filter = GpsFilter(ActivityKind.RUN)
        val mock = filter.consider(fix(timestampEpochMs = 1000, accuracy = 5.0, isMock = true))
        assertEquals(GpsRejectReason.MOCK, mock.reason)

        lock(filter, startMs = 2000)
        val staleWall = filter.consider(
            fix(
                timestampEpochMs = 4000,
                latitude = 12.97001,
                accuracy = 5.0,
                elapsedRealtimeNanos = 5_000_000_000,
            ),
        )
        assertEquals(GpsRejectReason.STALE, staleWall.reason)

        val staleMono = filter.consider(
            fix(
                timestampEpochMs = 5000,
                latitude = 12.97001,
                accuracy = 5.0,
                elapsedRealtimeNanos = 4_000_000_000,
            ),
        )
        assertEquals(GpsRejectReason.STALE, staleMono.reason)
    }

    @Test
    fun restoreAfterRebootAcceptsLaterWallClockFixWithResetMonotonicClock() {
        val filter = GpsFilter(ActivityKind.RUN)
        filter.restore(
            locked = true,
            last = fix(
                timestampEpochMs = 1_700_000_000_000,
                elapsedRealtimeNanos = 86_400_000_000_000,
            ),
            currentElapsedRealtimeNanos = 25_000_000,
        )

        val staleWall = filter.consider(
            fix(
                timestampEpochMs = 1_700_000_000_000,
                latitude = 12.97001,
                accuracy = 8.0,
                elapsedRealtimeNanos = 40_000_000,
            ),
        )
        assertEquals(GpsRejectReason.STALE, staleWall.reason)

        val accepted = filter.consider(
            fix(
                timestampEpochMs = 1_700_000_001_000,
                latitude = 12.97001,
                accuracy = 8.0,
                elapsedRealtimeNanos = 40_000_000,
            ),
        )
        assertTrue(accepted.accepted)
        assertEquals(40_000_000L, filter.lastAccepted?.elapsedRealtimeNanos)
    }

    private fun lock(
        filter: GpsFilter,
        startMs: Long = 1000,
        latitude: Double = 12.97,
        longitude: Double = 77.59,
        accuracy: Double = 8.0,
    ) {
        repeat(GPS_WARMUP_FIX_COUNT) { index ->
            filter.consider(
                fix(
                    timestampEpochMs = startMs + index * 1000L,
                    latitude = latitude,
                    longitude = longitude,
                    accuracy = accuracy,
                ),
            )
        }
    }

    private fun fix(
        timestampEpochMs: Long,
        latitude: Double = 12.97,
        longitude: Double = 77.59,
        accuracy: Double? = 8.0,
        elapsedRealtimeNanos: Long = timestampEpochMs * 1_000_000,
        isMock: Boolean = false,
    ): GpsFix {
        return GpsFix(
            timestampEpochMs = timestampEpochMs,
            latitude = latitude,
            longitude = longitude,
            elapsedRealtimeNanos = elapsedRealtimeNanos,
            horizontalAccuracyMeters = accuracy,
            isMock = isMock,
        )
    }
}
