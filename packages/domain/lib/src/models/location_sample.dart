/// One accepted GPS sample. Rejected fixes are not stored.
///
/// Canonical units: milliseconds, nanoseconds, degrees, meters, meters per
/// second, degrees bearing.
class LocationSample {
  const LocationSample({
    required this.sequence,
    required this.segmentIndex,
    required this.timestampEpochMs,
    required this.elapsedRealtimeNanos,
    required this.movingElapsedMs,
    required this.latitude,
    required this.longitude,
    required this.distanceDeltaMeters,
    required this.cumulativeDistanceMeters,
    this.id,
    this.activityId,
    this.altitudeMeters,
    this.horizontalAccuracyMeters,
    this.verticalAccuracyMeters,
    this.speedMps,
    this.bearingDeg,
  });

  final int? id;
  final String? activityId;
  final int sequence;
  final int segmentIndex;
  final int timestampEpochMs;
  final int elapsedRealtimeNanos;
  final int movingElapsedMs;
  final double latitude;
  final double longitude;
  final double? altitudeMeters;
  final double? horizontalAccuracyMeters;
  final double? verticalAccuracyMeters;
  final double? speedMps;
  final double? bearingDeg;
  final double distanceDeltaMeters;
  final double cumulativeDistanceMeters;
}
