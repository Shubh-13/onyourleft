import '../models/location_sample.dart';
import '../summary/activity_summary.dart';
import 'split.dart';
import 'split_interval.dart';
import 'split_sample.dart';

/// Maximum splits emitted for one call. Tiny intervals that would exceed this
/// throw [ArgumentError] so callers can keep the table and chart bounded.
/// Reasonable intervals such as 1 km or 1 min are unaffected.
const int maxSplitCount = 10000;

const double _distanceEpsilonMeters = 1e-6;

/// Computes post-hoc splits from ordered samples.
///
/// Empty or single-point tracks yield an empty list. Pause gaps are already
/// excluded from moving time and cumulative distance. Interpolation uses the
/// two samples that bracket each crossing. The last split may be partial and
/// is included. Results are unit-agnostic SI values.
///
/// [direction] selects the walk:
/// - [SplitDirection.timePerDistance] requires a [DistanceSplitInterval] `D`,
///   walks cumulative distance, and interpolates moving time at each `k * D`.
/// - [SplitDirection.distancePerTime] requires a [TimeSplitInterval] `T`,
///   walks moving time, and interpolates cumulative distance at each `k * T`.
///
/// A direction paired with the other interval type throws [ArgumentError].
List<Split> computeSplits({
  required List<SplitSample> samples,
  required SplitInterval interval,
  required SplitDirection direction,
}) {
  return switch ((direction, interval)) {
    (SplitDirection.timePerDistance, DistanceSplitInterval(:final meters)) =>
      samples.length < 2 ? const [] : _distanceSplits(samples, meters),
    (SplitDirection.distancePerTime, TimeSplitInterval(:final movingMs)) =>
      samples.length < 2 ? const [] : _timeSplits(samples, movingMs),
    (SplitDirection.timePerDistance, TimeSplitInterval()) =>
      throw ArgumentError.value(
        interval,
        'interval',
        'TimePerDistance requires a distance interval',
      ),
    (SplitDirection.distancePerTime, DistanceSplitInterval()) =>
      throw ArgumentError.value(
        interval,
        'interval',
        'DistancePerTime requires a time interval',
      ),
  };
}

/// Convenience wrapper over stored [LocationSample] rows.
List<Split> computeSplitsFromSamples({
  required List<LocationSample> samples,
  required SplitInterval interval,
  required SplitDirection direction,
}) {
  return computeSplits(
    samples: [
      for (final sample in samples) SplitSample.fromLocationSample(sample),
    ],
    interval: interval,
    direction: direction,
  );
}

List<Split> _distanceSplits(List<SplitSample> samples, double intervalMeters) {
  if (!intervalMeters.isFinite || intervalMeters <= 0) {
    throw ArgumentError.value(
      intervalMeters,
      'interval',
      'Distance interval must be a positive number of meters',
    );
  }

  final start = samples.first;
  final end = samples.last;
  final total = end.cumulativeDistanceMeters - start.cumulativeDistanceMeters;
  if (total <= _distanceEpsilonMeters) {
    return const [];
  }
  _guardSplitCount(total / intervalMeters);

  final splits = <Split>[];
  var splitStart = _TrackPoint.fromSample(start);
  var nextBoundary = start.cumulativeDistanceMeters + intervalMeters;
  var index = 0;

  while (nextBoundary < end.cumulativeDistanceMeters - _distanceEpsilonMeters) {
    final crossing = _interpolateAtDistance(samples, nextBoundary);
    splits.add(
      _splitFrom(
        index,
        splitStart,
        crossing,
        partial: false,
      ),
    );
    splitStart = crossing;
    nextBoundary += intervalMeters;
    index += 1;
  }

  final last = _TrackPoint.fromSample(end);
  final remaining =
      last.cumulativeDistanceMeters - splitStart.cumulativeDistanceMeters;
  if (remaining > _distanceEpsilonMeters) {
    splits.add(
      _splitFrom(
        index,
        splitStart,
        last,
        partial: remaining < intervalMeters - _distanceEpsilonMeters,
      ),
    );
  }
  return splits;
}

List<Split> _timeSplits(List<SplitSample> samples, int intervalMs) {
  if (intervalMs <= 0) {
    throw ArgumentError.value(
      intervalMs,
      'interval',
      'Time interval must be a positive number of moving milliseconds',
    );
  }

  final start = samples.first;
  final end = samples.last;
  final total = end.movingElapsedMs - start.movingElapsedMs;
  if (total <= 0) {
    return const [];
  }
  _guardSplitCount(total / intervalMs);

  final splits = <Split>[];
  var splitStart = _TrackPoint.fromSample(start);
  var nextBoundary = start.movingElapsedMs + intervalMs;
  var index = 0;

  while (nextBoundary < end.movingElapsedMs) {
    final crossing = _interpolateAtMovingTime(samples, nextBoundary);
    splits.add(
      _splitFrom(
        index,
        splitStart,
        crossing,
        partial: false,
      ),
    );
    splitStart = crossing;
    nextBoundary += intervalMs;
    index += 1;
  }

  final last = _TrackPoint.fromSample(end);
  final remaining = last.movingElapsedMs - splitStart.movingElapsedMs;
  if (remaining > 0) {
    splits.add(
      _splitFrom(
        index,
        splitStart,
        last,
        partial: remaining < intervalMs,
      ),
    );
  }
  return splits;
}

void _guardSplitCount(double estimated) {
  if (estimated > maxSplitCount) {
    throw ArgumentError(
      'Split interval is too small: more than $maxSplitCount splits',
    );
  }
}

Split _splitFrom(
  int index,
  _TrackPoint start,
  _TrackPoint end, {
  required bool partial,
}) {
  final durationMs = end.movingElapsedMs - start.movingElapsedMs;
  final distanceMeters =
      end.cumulativeDistanceMeters - start.cumulativeDistanceMeters;
  final safeDuration = durationMs < 0 ? 0 : durationMs;
  final safeDistance = distanceMeters < 0 ? 0.0 : distanceMeters;
  return Split(
    index: index,
    startMovingElapsedMs: start.movingElapsedMs,
    endMovingElapsedMs: end.movingElapsedMs,
    startCumulativeDistanceMeters: start.cumulativeDistanceMeters,
    endCumulativeDistanceMeters: end.cumulativeDistanceMeters,
    durationMs: safeDuration,
    distanceMeters: safeDistance,
    paceSecPerKm: averagePaceSecPerKm(
      movingDurationMs: safeDuration,
      distanceMeters: safeDistance,
    ),
    partial: partial,
  );
}

_TrackPoint _interpolateAtDistance(List<SplitSample> samples, double target) {
  for (var i = 1; i < samples.length; i++) {
    final previous = samples[i - 1];
    final current = samples[i];
    if (current.cumulativeDistanceMeters + _distanceEpsilonMeters < target) {
      continue;
    }
    return _interpolate(
      previous,
      current,
      axisStart: previous.cumulativeDistanceMeters,
      axisEnd: current.cumulativeDistanceMeters,
      target: target,
    );
  }
  return _TrackPoint.fromSample(samples.last);
}

_TrackPoint _interpolateAtMovingTime(List<SplitSample> samples, int target) {
  for (var i = 1; i < samples.length; i++) {
    final previous = samples[i - 1];
    final current = samples[i];
    if (current.movingElapsedMs < target) {
      continue;
    }
    return _interpolate(
      previous,
      current,
      axisStart: previous.movingElapsedMs.toDouble(),
      axisEnd: current.movingElapsedMs.toDouble(),
      target: target.toDouble(),
    );
  }
  return _TrackPoint.fromSample(samples.last);
}

_TrackPoint _interpolate(
  SplitSample previous,
  SplitSample current, {
  required double axisStart,
  required double axisEnd,
  required double target,
}) {
  if (axisEnd <= axisStart) {
    return _TrackPoint(
      timestampEpochMs: current.timestampEpochMs,
      movingElapsedMs: current.movingElapsedMs,
      cumulativeDistanceMeters: current.cumulativeDistanceMeters,
    );
  }
  final t = ((target - axisStart) / (axisEnd - axisStart)).clamp(0.0, 1.0);
  return _TrackPoint(
    timestampEpochMs: _lerpInt(
      previous.timestampEpochMs,
      current.timestampEpochMs,
      t,
    ),
    movingElapsedMs: _lerpInt(
      previous.movingElapsedMs,
      current.movingElapsedMs,
      t,
    ),
    cumulativeDistanceMeters: previous.cumulativeDistanceMeters +
        t *
            (current.cumulativeDistanceMeters -
                previous.cumulativeDistanceMeters),
  );
}

int _lerpInt(int start, int end, double t) =>
    (start + (end - start) * t).round();

class _TrackPoint {
  const _TrackPoint({
    required this.timestampEpochMs,
    required this.movingElapsedMs,
    required this.cumulativeDistanceMeters,
  });

  factory _TrackPoint.fromSample(SplitSample sample) {
    return _TrackPoint(
      timestampEpochMs: sample.timestampEpochMs,
      movingElapsedMs: sample.movingElapsedMs,
      cumulativeDistanceMeters: sample.cumulativeDistanceMeters,
    );
  }

  final int timestampEpochMs;
  final int movingElapsedMs;
  final double cumulativeDistanceMeters;
}
