/// One computed split. SI units: milliseconds, meters, seconds per kilometer.
class Split {
  const Split({
    required this.index,
    required this.startMovingElapsedMs,
    required this.endMovingElapsedMs,
    required this.startCumulativeDistanceMeters,
    required this.endCumulativeDistanceMeters,
    required this.durationMs,
    required this.distanceMeters,
    required this.paceSecPerKm,
    required this.partial,
  });

  final int index;
  final int startMovingElapsedMs;
  final int endMovingElapsedMs;
  final double startCumulativeDistanceMeters;
  final double endCumulativeDistanceMeters;
  final int durationMs;
  final double distanceMeters;
  final double? paceSecPerKm;
  final bool partial;
}
