import '../models/location_sample.dart';

/// Slim ordered projection used by [computeSplits].
class SplitSample {
  const SplitSample({
    required this.timestampEpochMs,
    required this.movingElapsedMs,
    required this.cumulativeDistanceMeters,
  });

  factory SplitSample.fromLocationSample(LocationSample sample) {
    return SplitSample(
      timestampEpochMs: sample.timestampEpochMs,
      movingElapsedMs: sample.movingElapsedMs,
      cumulativeDistanceMeters: sample.cumulativeDistanceMeters,
    );
  }

  final int timestampEpochMs;
  final int movingElapsedMs;
  final double cumulativeDistanceMeters;
}
