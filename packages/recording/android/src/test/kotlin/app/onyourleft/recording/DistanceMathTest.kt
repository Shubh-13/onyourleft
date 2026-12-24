package app.onyourleft.recording

import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class DistanceMathTest {
    @Test
    fun haversineUsesRadius6371000() {
        assertEquals(0.0, haversineMeters(12.97, 77.59, 12.97, 77.59), 0.0)
        val oneDegree = haversineMeters(0.0, 0.0, 1.0, 0.0)
        assertEquals(111195.0, oneDegree, 50.0)
        assertEquals(6371000.0, EARTH_RADIUS_METERS, 0.0)
    }

    @Test
    fun firstSampleOfSegmentHasZeroDelta() {
        val first = buildAcceptedSample(
            fix = gps(1000, 0.0, 0.0),
            sequence = 0,
            segmentIndex = 0,
            movingElapsedMs = 0,
            previous = null,
        )
        assertEquals(0.0, first.distanceDeltaMeters, 0.0)
        assertEquals(0.0, first.cumulativeDistanceMeters, 0.0)
    }

    @Test
    fun pauseGapIsExcludedAndStationaryFloorIsHalfMeter() {
        val first = buildAcceptedSample(gps(1000, 0.0, 0.0, 1.0), 0, 0, 0, null)
        val second = buildAcceptedSample(gps(2000, 0.00003, 0.0, 1.0), 1, 0, 1000, first)
        assertTrue(second.distanceDeltaMeters > 0)

        val noisy = buildAcceptedSample(gps(2000, 0.00003, 0.0, 8.0), 1, 0, 1000, first)
        assertEquals(0.0, noisy.distanceDeltaMeters, 0.0)
        assertEquals(first.latitude, noisy.latitude, 0.0)
        assertEquals(first.longitude, noisy.longitude, 0.0)

        val resumed = buildAcceptedSample(gps(10000, 0.01, 0.0), 2, 1, 2000, second)
        assertEquals(0.0, resumed.distanceDeltaMeters, 0.0)
        assertEquals(second.cumulativeDistanceMeters, resumed.cumulativeDistanceMeters, 0.0)

        val jitter = buildAcceptedSample(gps(3000, 0.000001, 0.0), 1, 0, 1000, first)
        assertEquals(0.0, jitter.distanceDeltaMeters, 0.0)
        assertEquals(first.latitude, jitter.latitude, 0.0)
        assertEquals(first.longitude, jitter.longitude, 0.0)
        assertEquals(0.5, STATIONARY_DISTANCE_METERS, 0.0)
    }

    private fun gps(
        timestampEpochMs: Long,
        latitude: Double,
        longitude: Double,
        accuracy: Double = 8.0,
    ): GpsFix {
        return GpsFix(
            timestampEpochMs = timestampEpochMs,
            latitude = latitude,
            longitude = longitude,
            elapsedRealtimeNanos = timestampEpochMs * 1_000_000,
            horizontalAccuracyMeters = accuracy,
        )
    }
}
