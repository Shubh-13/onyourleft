/// Raw GPS provider fix presented to [GpsFilter].
///
/// Canonical units: milliseconds, degrees, meters, meters per second.
class GpsFix {
  const GpsFix({
    required this.timestampEpochMs,
    required this.latitude,
    required this.longitude,
    required this.elapsedRealtimeNanos,
    this.altitudeMeters,
    this.horizontalAccuracyMeters,
    this.verticalAccuracyMeters,
    this.speedMps,
    this.bearingDeg,
    this.isMock = false,
  });

  final int timestampEpochMs;
  final double latitude;
  final double longitude;
  final double? altitudeMeters;
  final double? horizontalAccuracyMeters;
  final double? verticalAccuracyMeters;
  final double? speedMps;
  final double? bearingDeg;
  final bool isMock;
  final int elapsedRealtimeNanos;
}
