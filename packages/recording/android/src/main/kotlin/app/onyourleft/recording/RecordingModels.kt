package app.onyourleft.recording

internal enum class ActivityKind(val storage: String) {
    RUN("RUN"),
    WALK("WALK");

    companion object {
        fun fromStorage(value: String?): ActivityKind? = when (value) {
            "RUN" -> RUN
            "WALK" -> WALK
            else -> null
        }
    }
}

internal enum class SessionStatus(val storage: String) {
    IDLE("IDLE"),
    RECORDING("RECORDING"),
    PAUSED("PAUSED"),
    FINALIZING("FINALIZING"),
    COMPLETED("COMPLETED");

    val isActive: Boolean
        get() = this == RECORDING || this == PAUSED
}

internal data class GpsFix(
    val timestampEpochMs: Long,
    val latitude: Double,
    val longitude: Double,
    val elapsedRealtimeNanos: Long,
    val altitudeMeters: Double? = null,
    val horizontalAccuracyMeters: Double? = null,
    val verticalAccuracyMeters: Double? = null,
    val speedMps: Double? = null,
    val bearingDeg: Double? = null,
    val isMock: Boolean = false,
)

internal data class StoredSample(
    val sequence: Int,
    val segmentIndex: Int,
    val timestampEpochMs: Long,
    val elapsedRealtimeNanos: Long,
    val movingElapsedMs: Long,
    val latitude: Double,
    val longitude: Double,
    val altitudeMeters: Double?,
    val horizontalAccuracyMeters: Double?,
    val verticalAccuracyMeters: Double?,
    val speedMps: Double?,
    val bearingDeg: Double?,
    val distanceDeltaMeters: Double,
    val cumulativeDistanceMeters: Double,
)

internal data class PauseRow(
    val id: Long,
    val pausedAtEpochMs: Long,
    val resumedAtEpochMs: Long?,
)

internal data class ActivityHeader(
    val id: String,
    val type: ActivityKind,
    val status: SessionStatus,
    val startedAtEpochMs: Long,
    val endedAtEpochMs: Long?,
    val startedTimeZoneId: String,
    val elapsedDurationMs: Long,
    val movingDurationMs: Long,
    val pausedDurationMs: Long,
    val distanceMeters: Double,
    val avgPaceSecPerKm: Double?,
    val elevationGainMeters: Double?,
    val elevationLossMeters: Double?,
    val avgHeartRateBpm: Int?,
    val maxHeartRateBpm: Int?,
    val hasElevationData: Boolean,
    val hasHeartRateData: Boolean,
    val sampleCount: Int,
    val lastSampleSequence: Int,
    val currentSegmentIndex: Int,
    val updatedAtEpochMs: Long,
)

internal class RecordingFault(
    val code: String,
    override val message: String,
) : RuntimeException(message)
