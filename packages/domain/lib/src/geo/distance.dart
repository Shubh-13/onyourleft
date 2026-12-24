import '../models/gps_fix.dart';
import '../models/location_sample.dart';
import 'haversine.dart';

/// GPS jitter floor. Accepted fixes closer than this to the previous sample
/// in the same segment are stored with [LocationSample.distanceDeltaMeters] 0.
const double stationaryDistanceMeters = 0.5;

/// Distance delta and cumulative distance for a newly accepted fix.
class DistanceStep {
  const DistanceStep({
    required this.distanceDeltaMeters,
    required this.cumulativeDistanceMeters,
  });

  final double distanceDeltaMeters;
  final double cumulativeDistanceMeters;
}

/// Geodesic delta from [previous] to the new coordinates.
///
/// The first sample of a segment has delta 0, so pause gaps are excluded.
/// Near-stationary accepted fixes still produce a stored sample with delta 0
/// and keep the previous coordinates, so GPS wander does not accumulate into
/// a scribbled track. Cumulative distance is monotonic non-decreasing.
DistanceStep computeDistanceStep({
  required LocationSample? previous,
  required int segmentIndex,
  required double latitude,
  required double longitude,
  double? horizontalAccuracyMeters,
}) {
  final previousCumulative = previous?.cumulativeDistanceMeters ?? 0;
  if (previous == null || previous.segmentIndex != segmentIndex) {
    return DistanceStep(
      distanceDeltaMeters: 0,
      cumulativeDistanceMeters: previousCumulative,
    );
  }

  final raw = haversineMeters(
    latitude1: previous.latitude,
    longitude1: previous.longitude,
    latitude2: latitude,
    longitude2: longitude,
  );
  final accuracyFloor = [
    previous.horizontalAccuracyMeters ?? 0,
    horizontalAccuracyMeters ?? 0,
  ].reduce((left, right) => left > right ? left : right);
  final threshold = accuracyFloor > stationaryDistanceMeters
      ? accuracyFloor
      : stationaryDistanceMeters;
  final delta = raw < threshold ? 0.0 : raw;
  return DistanceStep(
    distanceDeltaMeters: delta,
    cumulativeDistanceMeters: previousCumulative + delta,
  );
}

/// Builds a stored sample from an accepted [GpsFix] and the previous sample.
LocationSample buildAcceptedSample({
  required GpsFix fix,
  required int sequence,
  required int segmentIndex,
  required int movingElapsedMs,
  required LocationSample? previous,
  String? activityId,
}) {
  final step = computeDistanceStep(
    previous: previous,
    segmentIndex: segmentIndex,
    latitude: fix.latitude,
    longitude: fix.longitude,
    horizontalAccuracyMeters: fix.horizontalAccuracyMeters,
  );
  final held = previous != null &&
      previous.segmentIndex == segmentIndex &&
      step.distanceDeltaMeters == 0;
  return LocationSample(
    activityId: activityId,
    sequence: sequence,
    segmentIndex: segmentIndex,
    timestampEpochMs: fix.timestampEpochMs,
    elapsedRealtimeNanos: fix.elapsedRealtimeNanos,
    movingElapsedMs: movingElapsedMs,
    latitude: held ? previous.latitude : fix.latitude,
    longitude: held ? previous.longitude : fix.longitude,
    altitudeMeters: fix.altitudeMeters,
    horizontalAccuracyMeters: fix.horizontalAccuracyMeters,
    verticalAccuracyMeters: fix.verticalAccuracyMeters,
    speedMps: fix.speedMps,
    bearingDeg: fix.bearingDeg,
    distanceDeltaMeters: step.distanceDeltaMeters,
    cumulativeDistanceMeters: step.cumulativeDistanceMeters,
  );
}
