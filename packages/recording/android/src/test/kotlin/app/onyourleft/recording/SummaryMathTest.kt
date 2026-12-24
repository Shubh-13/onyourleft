package app.onyourleft.recording

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class SummaryMathTest {
    @Test
    fun elevationIgnoresGpsAltitudeThatKeepsJumping() {
        val samples = (0 until 40).map { index ->
            sample(index, if (index % 2 == 0) 948.0 else 920.0)
        }
        val summary = computeElevationSummary(samples)
        assertTrue(summary.hasElevationData)
        assertTrue(summary.gainMeters!! < 8.0)
        assertTrue(summary.lossMeters!! < 8.0)
    }

    @Test
    fun sustainedClimbStillCountsAsElevationGain() {
        val samples = (0 until 40).map { index ->
            sample(index, 100.0 + index * 0.5)
        }
        val summary = computeElevationSummary(samples)
        assertTrue(summary.hasElevationData)
        assertTrue(summary.gainMeters!! > 8.0)
    }

    @Test
    fun summaryUsesMovingTimeAndLastCumulativeDistance() {
        val header = ActivityHeader(
            id = "a",
            type = ActivityKind.RUN,
            status = SessionStatus.RECORDING,
            startedAtEpochMs = 1000,
            endedAtEpochMs = null,
            startedTimeZoneId = "UTC",
            elapsedDurationMs = 0,
            movingDurationMs = 0,
            pausedDurationMs = 0,
            distanceMeters = 0.0,
            avgPaceSecPerKm = null,
            elevationGainMeters = null,
            elevationLossMeters = null,
            avgHeartRateBpm = null,
            maxHeartRateBpm = null,
            hasElevationData = false,
            hasHeartRateData = false,
            sampleCount = 0,
            lastSampleSequence = -1,
            currentSegmentIndex = 0,
            updatedAtEpochMs = 1000,
        )
        val samples = listOf(
            sample(0, 10.0, moving = 0, cumulative = 0.0, timestamp = 1000),
            sample(1, 16.0, moving = 300000, cumulative = 1000.0, timestamp = 301000),
        )
        val pauses = listOf(PauseRow(1, 301000, 361000))
        val summary = recomputeHeader(
            activity = header,
            samples = samples,
            pauses = pauses,
            heartRates = listOf(140, 160),
            nowEpochMs = 361000,
            endedAtEpochMs = 361000,
        )
        assertEquals(1000.0, summary.distanceMeters, 0.0)
        assertEquals(300000L, summary.movingDurationMs)
        assertEquals(360000L, summary.elapsedDurationMs)
        assertEquals(60000L, summary.pausedDurationMs)
        assertEquals(300.0, summary.avgPaceSecPerKm!!, 0.0)
        assertEquals(150, summary.avgHeartRateBpm)
        assertEquals(160, summary.maxHeartRateBpm)
        assertEquals(2, summary.sampleCount)
        assertEquals(1, summary.lastSampleSequence)
        assertEquals(SessionStatus.COMPLETED, summary.status)
    }

    @Test
    fun emptySamplesLeaveElevationUnset() {
        val summary = computeElevationSummary(emptyList())
        assertFalse(summary.hasElevationData)
        assertNull(summary.gainMeters)
        assertNull(averagePaceSecPerKm(300000, 0.0))
    }

    private fun sample(
        sequence: Int,
        altitude: Double?,
        moving: Long = sequence * 1000L,
        cumulative: Double = 0.0,
        timestamp: Long = sequence * 1000L,
    ): StoredSample {
        return StoredSample(
            sequence = sequence,
            segmentIndex = 0,
            timestampEpochMs = timestamp,
            elapsedRealtimeNanos = timestamp * 1_000_000,
            movingElapsedMs = moving,
            latitude = 0.0,
            longitude = 0.0,
            altitudeMeters = altitude,
            horizontalAccuracyMeters = 8.0,
            verticalAccuracyMeters = null,
            speedMps = null,
            bearingDeg = null,
            distanceDeltaMeters = 0.0,
            cumulativeDistanceMeters = cumulative,
        )
    }
}
