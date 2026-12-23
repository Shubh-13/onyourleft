import 'package:domain/domain.dart';

GpsFix fix({
  required int timestampEpochMs,
  required double latitude,
  required double longitude,
  int? elapsedRealtimeNanos,
  double? accuracy = 8,
  double? altitude,
  double? speed,
  double? bearing,
  bool isMock = false,
}) {
  return GpsFix(
    timestampEpochMs: timestampEpochMs,
    latitude: latitude,
    longitude: longitude,
    elapsedRealtimeNanos:
        elapsedRealtimeNanos ?? timestampEpochMs * 1000000,
    altitudeMeters: altitude,
    horizontalAccuracyMeters: accuracy,
    speedMps: speed,
    bearingDeg: bearing,
    isMock: isMock,
  );
}

LocationSample sample({
  required int sequence,
  required int timestampEpochMs,
  required int movingElapsedMs,
  required double latitude,
  required double longitude,
  required double distanceDeltaMeters,
  required double cumulativeDistanceMeters,
  int segmentIndex = 0,
  double? altitude,
}) {
  return LocationSample(
    sequence: sequence,
    segmentIndex: segmentIndex,
    timestampEpochMs: timestampEpochMs,
    elapsedRealtimeNanos: timestampEpochMs * 1000000,
    movingElapsedMs: movingElapsedMs,
    latitude: latitude,
    longitude: longitude,
    altitudeMeters: altitude,
    horizontalAccuracyMeters: 8,
    distanceDeltaMeters: distanceDeltaMeters,
    cumulativeDistanceMeters: cumulativeDistanceMeters,
  );
}

SplitSample splitSample({
  required int timestampEpochMs,
  required int movingElapsedMs,
  required double cumulativeDistanceMeters,
}) {
  return SplitSample(
    timestampEpochMs: timestampEpochMs,
    movingElapsedMs: movingElapsedMs,
    cumulativeDistanceMeters: cumulativeDistanceMeters,
  );
}

Activity blankActivity({
  ActivityType type = ActivityType.run,
  ActivityStatus status = ActivityStatus.completed,
  int startedAtEpochMs = 0,
  int? endedAtEpochMs = 0,
}) {
  return Activity(
    id: 'activity-1',
    type: type,
    status: status,
    startedAtEpochMs: startedAtEpochMs,
    endedAtEpochMs: endedAtEpochMs,
    startedTimeZoneId: 'UTC',
    elapsedDurationMs: 0,
    movingDurationMs: 0,
    pausedDurationMs: 0,
    distanceMeters: 0,
    hasElevationData: false,
    hasHeartRateData: false,
    sampleCount: 0,
    lastSampleSequence: -1,
    currentSegmentIndex: 0,
    updatedAtEpochMs: startedAtEpochMs,
  );
}
