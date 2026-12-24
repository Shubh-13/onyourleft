import 'package:domain/domain.dart';
import 'package:test/test.dart';

import 'support/samples.dart';

void main() {
  test('recomputes distance, durations, pace, elevation, and counts', () {
    final samples = [
      sample(
        sequence: 0,
        timestampEpochMs: 1000,
        movingElapsedMs: 0,
        latitude: 0,
        longitude: 0,
        distanceDeltaMeters: 0,
        cumulativeDistanceMeters: 0,
        altitude: 10,
      ),
      sample(
        sequence: 1,
        timestampEpochMs: 301000,
        movingElapsedMs: 300000,
        latitude: 0.009,
        longitude: 0,
        distanceDeltaMeters: 1000,
        cumulativeDistanceMeters: 1000,
        altitude: 16,
      ),
    ];
    final pauses = [
      const PauseInterval(pausedAtEpochMs: 301000, resumedAtEpochMs: 361000),
    ];
    final heartRates = [
      const HeartRateSample(timestampEpochMs: 2000, bpm: 140),
      const HeartRateSample(timestampEpochMs: 3000, bpm: 160),
    ];

    final summary = recomputeActivitySummary(
      activity: blankActivity(
        startedAtEpochMs: 1000,
        endedAtEpochMs: 361000,
      ),
      samples: samples,
      pauses: pauses,
      heartRates: heartRates,
    );

    expect(summary.distanceMeters, 1000);
    expect(summary.movingDurationMs, 300000);
    expect(summary.elapsedDurationMs, 360000);
    expect(summary.pausedDurationMs, 60000);
    expect(summary.avgPaceSecPerKm, 300);
    expect(summary.hasElevationData, isTrue);
    expect(summary.elevationGainMeters, 6);
    expect(summary.hasHeartRateData, isTrue);
    expect(summary.avgHeartRateBpm, 150);
    expect(summary.maxHeartRateBpm, 160);
    expect(summary.sampleCount, 2);
    expect(summary.lastSampleSequence, 1);
  });

  test('average pace uses moving time and is null when distance is 0', () {
    expect(
      averagePaceSecPerKm(movingDurationMs: 300000, distanceMeters: 1000),
      300,
    );
    expect(
      averagePaceSecPerKm(movingDurationMs: 300000, distanceMeters: 0),
      isNull,
    );

    final summary = recomputeActivitySummary(
      activity: blankActivity(startedAtEpochMs: 0, endedAtEpochMs: 10000),
      samples: [
        sample(
          sequence: 0,
          timestampEpochMs: 0,
          movingElapsedMs: 0,
          latitude: 0,
          longitude: 0,
          distanceDeltaMeters: 0,
          cumulativeDistanceMeters: 0,
        ),
        sample(
          sequence: 1,
          timestampEpochMs: 5000,
          movingElapsedMs: 5000,
          latitude: 0,
          longitude: 0,
          distanceDeltaMeters: 0,
          cumulativeDistanceMeters: 0,
        ),
      ],
      pauses: const [],
    );
    expect(summary.avgPaceSecPerKm, isNull);
    expect(summary.distanceMeters, 0);
  });

  test('empty samples reset counts and leave elevation and heart rate unset', () {
    final summary = recomputeActivitySummary(
      activity: blankActivity(startedAtEpochMs: 0, endedAtEpochMs: 5000),
      samples: const [],
      pauses: const [],
    );
    expect(summary.sampleCount, 0);
    expect(summary.lastSampleSequence, -1);
    expect(summary.hasElevationData, isFalse);
    expect(summary.elevationGainMeters, isNull);
    expect(summary.hasHeartRateData, isFalse);
    expect(summary.avgHeartRateBpm, isNull);
  });
}
