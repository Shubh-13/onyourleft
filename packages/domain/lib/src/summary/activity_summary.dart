import '../elevation/elevation_summary.dart';
import '../models/activity.dart';
import '../models/heart_rate_sample.dart';
import '../models/location_sample.dart';
import '../models/pause_interval.dart';

/// Recomputes cached activity summary fields from samples and pause intervals.
///
/// Average pace uses moving time, not elapsed wall time, and is null when
/// distance is 0. Elevation and heart rate stay null when those series are
/// absent.
Activity recomputeActivitySummary({
  required Activity activity,
  required List<LocationSample> samples,
  required List<PauseInterval> pauses,
  List<HeartRateSample> heartRates = const [],
  int? nowEpochMs,
}) {
  final endEpochMs = activity.endedAtEpochMs ??
      nowEpochMs ??
      (samples.isEmpty
          ? activity.startedAtEpochMs
          : samples.last.timestampEpochMs);

  final elapsedDurationMs = _nonNegative(endEpochMs - activity.startedAtEpochMs);
  final pausedDurationMs = pausedDurationFromIntervals(
    pauses,
    untilEpochMs: endEpochMs,
  );
  final movingDurationMs = samples.isEmpty
      ? _nonNegative(elapsedDurationMs - pausedDurationMs)
      : samples.last.movingElapsedMs;
  final distanceMeters =
      samples.isEmpty ? 0.0 : samples.last.cumulativeDistanceMeters;
  final elevation = computeElevationSummary(samples);
  final heart = _heartRateSummary(heartRates);

  return activity.copyWith(
    elapsedDurationMs: elapsedDurationMs,
    movingDurationMs: movingDurationMs,
    pausedDurationMs: pausedDurationMs,
    distanceMeters: distanceMeters,
    avgPaceSecPerKm: averagePaceSecPerKm(
      movingDurationMs: movingDurationMs,
      distanceMeters: distanceMeters,
    ),
    clearAvgPace: distanceMeters <= 0,
    elevationGainMeters: elevation.gainMeters,
    clearElevationGain: !elevation.hasElevationData,
    elevationLossMeters: elevation.lossMeters,
    clearElevationLoss: !elevation.hasElevationData,
    avgHeartRateBpm: heart.avgBpm,
    clearAvgHeartRate: !heart.hasData,
    maxHeartRateBpm: heart.maxBpm,
    clearMaxHeartRate: !heart.hasData,
    hasElevationData: elevation.hasElevationData,
    hasHeartRateData: heart.hasData,
    sampleCount: samples.length,
    lastSampleSequence: samples.isEmpty ? -1 : samples.last.sequence,
    currentSegmentIndex:
        samples.isEmpty ? activity.currentSegmentIndex : samples.last.segmentIndex,
    updatedAtEpochMs: endEpochMs,
  );
}

/// Average pace in seconds per kilometer. Null when [distanceMeters] is 0.
double? averagePaceSecPerKm({
  required int movingDurationMs,
  required double distanceMeters,
}) {
  if (distanceMeters <= 0) {
    return null;
  }
  return movingDurationMs / distanceMeters;
}

int pausedDurationFromIntervals(
  List<PauseInterval> pauses, {
  required int untilEpochMs,
}) {
  var total = 0;
  for (final pause in pauses) {
    total += pause.durationMs(untilEpochMs: untilEpochMs);
  }
  return total;
}

class _HeartRateSummary {
  const _HeartRateSummary({
    required this.hasData,
    this.avgBpm,
    this.maxBpm,
  });

  final bool hasData;
  final int? avgBpm;
  final int? maxBpm;
}

_HeartRateSummary _heartRateSummary(List<HeartRateSample> samples) {
  if (samples.isEmpty) {
    return const _HeartRateSummary(hasData: false);
  }
  var sum = 0;
  var maxBpm = samples.first.bpm;
  for (final sample in samples) {
    sum += sample.bpm;
    if (sample.bpm > maxBpm) {
      maxBpm = sample.bpm;
    }
  }
  return _HeartRateSummary(
    hasData: true,
    avgBpm: (sum / samples.length).round(),
    maxBpm: maxBpm,
  );
}

int _nonNegative(int value) => value < 0 ? 0 : value;
