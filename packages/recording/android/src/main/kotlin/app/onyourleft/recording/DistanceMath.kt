package app.onyourleft.recording

import kotlin.math.atan2
import kotlin.math.cos
import kotlin.math.sin
import kotlin.math.sqrt

/** Mean Earth radius used by domain haversine, in meters. */
internal const val EARTH_RADIUS_METERS = 6371000.0

/** GPS jitter floor copied from domain `stationaryDistanceMeters`. */
internal const val STATIONARY_DISTANCE_METERS = 0.5

/**
 * Near-stationary accepted fixes keep the previous coordinates so GPS wander
 * does not accumulate into a scribbled track. Distance delta stays 0.
 */

internal data class DistanceStep(
    val distanceDeltaMeters: Double,
    val cumulativeDistanceMeters: Double,
)

internal fun haversineMeters(
    latitude1: Double,
    longitude1: Double,
    latitude2: Double,
    longitude2: Double,
): Double {
    val lat1 = Math.toRadians(latitude1)
    val lat2 = Math.toRadians(latitude2)
    val dLat = Math.toRadians(latitude2 - latitude1)
    val dLon = Math.toRadians(longitude2 - longitude1)
    val sinDLat = sin(dLat / 2)
    val sinDLon = sin(dLon / 2)
    val a = sinDLat * sinDLat + cos(lat1) * cos(lat2) * sinDLon * sinDLon
    val c = 2 * atan2(sqrt(a), sqrt(1 - a))
    return EARTH_RADIUS_METERS * c
}

internal fun computeDistanceStep(
    previous: StoredSample?,
    segmentIndex: Int,
    latitude: Double,
    longitude: Double,
    horizontalAccuracyMeters: Double? = null,
): DistanceStep {
    val previousCumulative = previous?.cumulativeDistanceMeters ?: 0.0
    if (previous == null || previous.segmentIndex != segmentIndex) {
        return DistanceStep(0.0, previousCumulative)
    }
    val raw = haversineMeters(
        previous.latitude,
        previous.longitude,
        latitude,
        longitude,
    )
    val accuracyFloor = maxOf(
        previous.horizontalAccuracyMeters ?: 0.0,
        horizontalAccuracyMeters ?: 0.0,
    )
    val threshold = maxOf(STATIONARY_DISTANCE_METERS, accuracyFloor)
    val delta = if (raw < threshold) 0.0 else raw
    return DistanceStep(delta, previousCumulative + delta)
}

internal fun buildAcceptedSample(
    fix: GpsFix,
    sequence: Int,
    segmentIndex: Int,
    movingElapsedMs: Long,
    previous: StoredSample?,
): StoredSample {
    val step = computeDistanceStep(
        previous = previous,
        segmentIndex = segmentIndex,
        latitude = fix.latitude,
        longitude = fix.longitude,
        horizontalAccuracyMeters = fix.horizontalAccuracyMeters,
    )
    val heldPrevious = previous?.takeIf {
        it.segmentIndex == segmentIndex && step.distanceDeltaMeters == 0.0
    }
    return StoredSample(
        sequence = sequence,
        segmentIndex = segmentIndex,
        timestampEpochMs = fix.timestampEpochMs,
        elapsedRealtimeNanos = fix.elapsedRealtimeNanos,
        movingElapsedMs = movingElapsedMs,
        latitude = heldPrevious?.latitude ?: fix.latitude,
        longitude = heldPrevious?.longitude ?: fix.longitude,
        altitudeMeters = fix.altitudeMeters,
        horizontalAccuracyMeters = fix.horizontalAccuracyMeters,
        verticalAccuracyMeters = fix.verticalAccuracyMeters,
        speedMps = fix.speedMps,
        bearingDeg = fix.bearingDeg,
        distanceDeltaMeters = step.distanceDeltaMeters,
        cumulativeDistanceMeters = step.cumulativeDistanceMeters,
    )
}
