package app.onyourleft.recording

internal fun idleSnapshot(): Map<String, Any?> {
    return mapOf(
        "status" to SessionStatus.IDLE.storage,
        "movingDurationMs" to 0,
        "distanceMeters" to 0.0,
        "gpsLocked" to false,
        "activityId" to null,
        "type" to null,
        "lastLatitude" to null,
        "lastLongitude" to null,
        "latestSample" to null,
    )
}

internal fun sessionSnapshot(
    status: SessionStatus,
    header: ActivityHeader?,
    movingDurationMs: Long,
    distanceMeters: Double,
    gpsLocked: Boolean,
    latest: StoredSample?,
): Map<String, Any?> {
    return mapOf(
        "status" to status.storage,
        "movingDurationMs" to movingDurationMs,
        "distanceMeters" to distanceMeters,
        "gpsLocked" to gpsLocked,
        "activityId" to header?.id,
        "type" to header?.type?.storage,
        "lastLatitude" to latest?.latitude,
        "lastLongitude" to latest?.longitude,
        "latestSample" to latest?.toSnapshotMap(),
    )
}

private fun StoredSample.toSnapshotMap(): Map<String, Any?> {
    return mapOf(
        "sequence" to sequence,
        "segmentIndex" to segmentIndex,
        "timestampEpochMs" to timestampEpochMs,
        "elapsedRealtimeNanos" to elapsedRealtimeNanos,
        "movingElapsedMs" to movingElapsedMs,
        "latitude" to latitude,
        "longitude" to longitude,
        "distanceDeltaMeters" to distanceDeltaMeters,
        "cumulativeDistanceMeters" to cumulativeDistanceMeters,
        "altitudeMeters" to altitudeMeters,
        "horizontalAccuracyMeters" to horizontalAccuracyMeters,
        "speedMps" to speedMps,
        "bearingDeg" to bearingDeg,
    )
}
