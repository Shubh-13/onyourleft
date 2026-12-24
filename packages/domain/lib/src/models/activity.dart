import 'activity_status.dart';
import 'activity_type.dart';

/// Activity header. Summary columns are caches recomputed from samples.
///
/// Canonical units: milliseconds, meters, seconds per kilometer, bpm.
class Activity {
  const Activity({
    required this.id,
    required this.type,
    required this.status,
    required this.startedAtEpochMs,
    required this.startedTimeZoneId,
    required this.elapsedDurationMs,
    required this.movingDurationMs,
    required this.pausedDurationMs,
    required this.distanceMeters,
    required this.hasElevationData,
    required this.hasHeartRateData,
    required this.sampleCount,
    required this.lastSampleSequence,
    required this.currentSegmentIndex,
    required this.updatedAtEpochMs,
    this.endedAtEpochMs,
    this.avgPaceSecPerKm,
    this.elevationGainMeters,
    this.elevationLossMeters,
    this.avgHeartRateBpm,
    this.maxHeartRateBpm,
    this.title,
    this.notes,
    this.mapSnapshotPath,
  });

  final String id;
  final ActivityType type;
  final ActivityStatus status;
  final int startedAtEpochMs;
  final int? endedAtEpochMs;
  final String startedTimeZoneId;
  final int elapsedDurationMs;
  final int movingDurationMs;
  final int pausedDurationMs;
  final double distanceMeters;
  final double? avgPaceSecPerKm;
  final double? elevationGainMeters;
  final double? elevationLossMeters;
  final int? avgHeartRateBpm;
  final int? maxHeartRateBpm;
  final bool hasElevationData;
  final bool hasHeartRateData;
  final int sampleCount;
  final int lastSampleSequence;
  final int currentSegmentIndex;
  final int updatedAtEpochMs;
  final String? title;
  final String? notes;
  final String? mapSnapshotPath;

  Activity copyWith({
    String? id,
    ActivityType? type,
    ActivityStatus? status,
    int? startedAtEpochMs,
    int? endedAtEpochMs,
    bool clearEndedAt = false,
    String? startedTimeZoneId,
    int? elapsedDurationMs,
    int? movingDurationMs,
    int? pausedDurationMs,
    double? distanceMeters,
    double? avgPaceSecPerKm,
    bool clearAvgPace = false,
    double? elevationGainMeters,
    bool clearElevationGain = false,
    double? elevationLossMeters,
    bool clearElevationLoss = false,
    int? avgHeartRateBpm,
    bool clearAvgHeartRate = false,
    int? maxHeartRateBpm,
    bool clearMaxHeartRate = false,
    bool? hasElevationData,
    bool? hasHeartRateData,
    int? sampleCount,
    int? lastSampleSequence,
    int? currentSegmentIndex,
    int? updatedAtEpochMs,
    String? title,
    bool clearTitle = false,
    String? notes,
    bool clearNotes = false,
    String? mapSnapshotPath,
    bool clearMapSnapshotPath = false,
  }) {
    return Activity(
      id: id ?? this.id,
      type: type ?? this.type,
      status: status ?? this.status,
      startedAtEpochMs: startedAtEpochMs ?? this.startedAtEpochMs,
      endedAtEpochMs:
          clearEndedAt ? null : (endedAtEpochMs ?? this.endedAtEpochMs),
      startedTimeZoneId: startedTimeZoneId ?? this.startedTimeZoneId,
      elapsedDurationMs: elapsedDurationMs ?? this.elapsedDurationMs,
      movingDurationMs: movingDurationMs ?? this.movingDurationMs,
      pausedDurationMs: pausedDurationMs ?? this.pausedDurationMs,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      avgPaceSecPerKm:
          clearAvgPace ? null : (avgPaceSecPerKm ?? this.avgPaceSecPerKm),
      elevationGainMeters: clearElevationGain
          ? null
          : (elevationGainMeters ?? this.elevationGainMeters),
      elevationLossMeters: clearElevationLoss
          ? null
          : (elevationLossMeters ?? this.elevationLossMeters),
      avgHeartRateBpm:
          clearAvgHeartRate ? null : (avgHeartRateBpm ?? this.avgHeartRateBpm),
      maxHeartRateBpm:
          clearMaxHeartRate ? null : (maxHeartRateBpm ?? this.maxHeartRateBpm),
      hasElevationData: hasElevationData ?? this.hasElevationData,
      hasHeartRateData: hasHeartRateData ?? this.hasHeartRateData,
      sampleCount: sampleCount ?? this.sampleCount,
      lastSampleSequence: lastSampleSequence ?? this.lastSampleSequence,
      currentSegmentIndex: currentSegmentIndex ?? this.currentSegmentIndex,
      updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
      title: clearTitle ? null : (title ?? this.title),
      notes: clearNotes ? null : (notes ?? this.notes),
      mapSnapshotPath: clearMapSnapshotPath
          ? null
          : (mapSnapshotPath ?? this.mapSnapshotPath),
    );
  }
}
