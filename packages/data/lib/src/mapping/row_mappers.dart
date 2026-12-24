import 'package:domain/domain.dart';
import 'package:drift/drift.dart';

import '../database/activity_database.dart';

Activity activityFromRow(ActivityRow row) {
  return Activity(
    id: row.id,
    type: ActivityType.fromStorage(row.type),
    status: ActivityStatus.fromStorage(row.status),
    startedAtEpochMs: row.startedAtEpochMs,
    endedAtEpochMs: row.endedAtEpochMs,
    startedTimeZoneId: row.startedTimeZoneId,
    elapsedDurationMs: row.elapsedDurationMs,
    movingDurationMs: row.movingDurationMs,
    pausedDurationMs: row.pausedDurationMs,
    distanceMeters: row.distanceMeters,
    avgPaceSecPerKm: row.avgPaceSecPerKm,
    elevationGainMeters: row.elevationGainMeters,
    elevationLossMeters: row.elevationLossMeters,
    avgHeartRateBpm: row.avgHeartRateBpm,
    maxHeartRateBpm: row.maxHeartRateBpm,
    hasElevationData: row.hasElevationData != 0,
    hasHeartRateData: row.hasHeartRateData != 0,
    sampleCount: row.sampleCount,
    lastSampleSequence: row.lastSampleSequence,
    currentSegmentIndex: row.currentSegmentIndex,
    updatedAtEpochMs: row.updatedAtEpochMs,
    title: row.title,
    notes: row.notes,
    mapSnapshotPath: row.mapSnapshotPath,
  );
}

ActivitiesCompanion activityToCompanion(Activity activity) {
  return ActivitiesCompanion(
    id: Value(activity.id),
    type: Value(activity.type.storageValue),
    status: Value(activity.status.storageValue),
    startedAtEpochMs: Value(activity.startedAtEpochMs),
    endedAtEpochMs: Value(activity.endedAtEpochMs),
    startedTimeZoneId: Value(activity.startedTimeZoneId),
    elapsedDurationMs: Value(activity.elapsedDurationMs),
    movingDurationMs: Value(activity.movingDurationMs),
    pausedDurationMs: Value(activity.pausedDurationMs),
    distanceMeters: Value(activity.distanceMeters),
    avgPaceSecPerKm: Value(activity.avgPaceSecPerKm),
    elevationGainMeters: Value(activity.elevationGainMeters),
    elevationLossMeters: Value(activity.elevationLossMeters),
    avgHeartRateBpm: Value(activity.avgHeartRateBpm),
    maxHeartRateBpm: Value(activity.maxHeartRateBpm),
    hasElevationData: Value(activity.hasElevationData ? 1 : 0),
    hasHeartRateData: Value(activity.hasHeartRateData ? 1 : 0),
    sampleCount: Value(activity.sampleCount),
    lastSampleSequence: Value(activity.lastSampleSequence),
    currentSegmentIndex: Value(activity.currentSegmentIndex),
    updatedAtEpochMs: Value(activity.updatedAtEpochMs),
    title: Value(activity.title),
    notes: Value(activity.notes),
    mapSnapshotPath: Value(activity.mapSnapshotPath),
  );
}

LocationSample locationSampleFromRow(LocationSampleRow row) {
  return LocationSample(
    id: row.id,
    activityId: row.activityId,
    sequence: row.sequence,
    segmentIndex: row.segmentIndex,
    timestampEpochMs: row.timestampEpochMs,
    elapsedRealtimeNanos: row.elapsedRealtimeNanos,
    movingElapsedMs: row.movingElapsedMs,
    latitude: row.latitude,
    longitude: row.longitude,
    altitudeMeters: row.altitudeMeters,
    horizontalAccuracyMeters: row.horizontalAccuracyMeters,
    verticalAccuracyMeters: row.verticalAccuracyMeters,
    speedMps: row.speedMps,
    bearingDeg: row.bearingDeg,
    distanceDeltaMeters: row.distanceDeltaMeters,
    cumulativeDistanceMeters: row.cumulativeDistanceMeters,
  );
}

HeartRateSample heartRateSampleFromRow(HeartRateSampleRow row) {
  return HeartRateSample(
    id: row.id,
    activityId: row.activityId,
    timestampEpochMs: row.timestampEpochMs,
    bpm: row.bpm,
  );
}

PauseInterval pauseIntervalFromRow(PauseIntervalRow row) {
  return PauseInterval(
    id: row.id,
    activityId: row.activityId,
    pausedAtEpochMs: row.pausedAtEpochMs,
    resumedAtEpochMs: row.resumedAtEpochMs,
  );
}
