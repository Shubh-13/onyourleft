import 'dart:math' as math;

import 'package:domain/domain.dart';

import '../database/activity_database.dart';
import '../repositories/activity_repository.dart';
import '../repositories/heart_rate_repository.dart';
import '../repositories/pause_repository.dart';
import '../repositories/sample_repository.dart';

/// Inserts a completed run with a graphable track.
///
/// Debug and screenshot helper only. Production UI must not call this.
class DebugSeed {
  DebugSeed(ActivityDatabase db)
      : _activities = ActivityRepository(db),
        _samples = SampleRepository(db),
        _heartRates = HeartRateRepository(db),
        _pauses = PauseRepository(db);

  final ActivityRepository _activities;
  final SampleRepository _samples;
  final HeartRateRepository _heartRates;
  final PauseRepository _pauses;

  /// Writes one completed run with elevation, optional heart rate, and a pause.
  ///
  /// [sampleCount] is the number of accepted GPS rows. The default is enough
  /// for detail graphs. Production UI must not call this.
  Future<Activity> insertCompletedRun({
    String id = 'seed-completed-run',
    int startedAtEpochMs = 1700000000000,
    String startedTimeZoneId = 'UTC',
    int sampleCount = 90,
    bool includeHeartRate = true,
    bool includePause = true,
  }) async {
    if (sampleCount < 2) {
      throw ArgumentError.value(sampleCount, 'sampleCount', 'Need at least 2');
    }

    final pauseAfterIndex = includePause ? sampleCount ~/ 2 : -1;
    const pauseDurationMs = 15000;
    const stepMs = 1000;
    const startLat = 12.9716;
    const startLon = 77.5946;

    final samples = <LocationSample>[];
    LocationSample? previous;
    var movingElapsedMs = 0;
    var segmentIndex = 0;
    var wallClockMs = startedAtEpochMs;

    for (var sequence = 0; sequence < sampleCount; sequence++) {
      if (sequence > 0) {
        movingElapsedMs += stepMs;
        wallClockMs += stepMs;
      }
      if (includePause && sequence == pauseAfterIndex) {
        wallClockMs += pauseDurationMs;
        segmentIndex += 1;
      }

      final progress = sequence / (sampleCount - 1);
      final latitude = startLat + progress * 0.012;
      final longitude = startLon + math.sin(progress * math.pi) * 0.004;
      final altitude = 920.0 + math.sin(progress * math.pi * 2) * 18.0;
      final sample = buildAcceptedSample(
        fix: GpsFix(
          timestampEpochMs: wallClockMs,
          latitude: latitude,
          longitude: longitude,
          elapsedRealtimeNanos: wallClockMs * 1000000,
          altitudeMeters: altitude,
          horizontalAccuracyMeters: 6,
          verticalAccuracyMeters: 8,
          speedMps: 3.1,
          bearingDeg: 20,
        ),
        sequence: sequence,
        segmentIndex: segmentIndex,
        movingElapsedMs: movingElapsedMs,
        previous: previous,
        activityId: id,
      );
      samples.add(sample);
      previous = sample;
    }

    final pauses = <PauseInterval>[];
    if (includePause) {
      final pausedAt = samples[pauseAfterIndex - 1].timestampEpochMs + stepMs;
      pauses.add(
        PauseInterval(
          activityId: id,
          pausedAtEpochMs: pausedAt,
          resumedAtEpochMs: pausedAt + pauseDurationMs,
        ),
      );
    }

    final heartRates = <HeartRateSample>[];
    if (includeHeartRate) {
      for (var i = 0; i < sampleCount; i += 2) {
        heartRates.add(
          HeartRateSample(
            activityId: id,
            timestampEpochMs: samples[i].timestampEpochMs,
            bpm: 138 + (i % 12),
          ),
        );
      }
    }

    final endedAtEpochMs = samples.last.timestampEpochMs;
    final draft = Activity(
      id: id,
      type: ActivityType.run,
      status: ActivityStatus.completed,
      startedAtEpochMs: startedAtEpochMs,
      endedAtEpochMs: endedAtEpochMs,
      startedTimeZoneId: startedTimeZoneId,
      elapsedDurationMs: 0,
      movingDurationMs: 0,
      pausedDurationMs: 0,
      distanceMeters: 0,
      hasElevationData: false,
      hasHeartRateData: false,
      sampleCount: 0,
      lastSampleSequence: -1,
      currentSegmentIndex: 0,
      updatedAtEpochMs: endedAtEpochMs,
    );
    final completed = recomputeActivitySummary(
      activity: draft,
      samples: samples,
      pauses: pauses,
      heartRates: heartRates,
    );

    await _activities.insertActivity(completed);
    await _samples.insertLocationSamples(activityId: id, samples: samples);
    if (pauses.isNotEmpty) {
      for (final pause in pauses) {
        await _pauses.insertInterval(activityId: id, interval: pause);
      }
    }
    if (heartRates.isNotEmpty) {
      await _heartRates.insertSamples(activityId: id, samples: heartRates);
    }
    return completed;
  }
}
