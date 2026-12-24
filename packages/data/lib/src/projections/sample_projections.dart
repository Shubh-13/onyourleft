/// Map polyline vertex. Loaded ordered by sample sequence.
class MapTrackPoint {
  const MapTrackPoint({
    required this.segmentIndex,
    required this.latitude,
    required this.longitude,
  });

  final int segmentIndex;
  final double latitude;
  final double longitude;
}

/// Slim ordered row for post-hoc split computation.
class SplitProjection {
  const SplitProjection({
    required this.sequence,
    required this.movingElapsedMs,
    required this.cumulativeDistanceMeters,
    required this.timestampEpochMs,
  });

  final int sequence;
  final int movingElapsedMs;
  final double cumulativeDistanceMeters;
  final int timestampEpochMs;
}

/// Pace graph point over moving time and distance.
class PaceGraphPoint {
  const PaceGraphPoint({
    required this.sequence,
    required this.movingElapsedMs,
    required this.cumulativeDistanceMeters,
    required this.timestampEpochMs,
    this.speedMps,
  });

  final int sequence;
  final int movingElapsedMs;
  final double cumulativeDistanceMeters;
  final int timestampEpochMs;
  final double? speedMps;
}

/// Elevation graph point. Only samples with altitude are returned.
class ElevationGraphPoint {
  const ElevationGraphPoint({
    required this.sequence,
    required this.movingElapsedMs,
    required this.cumulativeDistanceMeters,
    required this.altitudeMeters,
  });

  final int sequence;
  final int movingElapsedMs;
  final double cumulativeDistanceMeters;
  final double altitudeMeters;
}

/// Heart-rate graph point.
class HeartRateGraphPoint {
  const HeartRateGraphPoint({
    required this.timestampEpochMs,
    required this.bpm,
  });

  final int timestampEpochMs;
  final int bpm;
}
