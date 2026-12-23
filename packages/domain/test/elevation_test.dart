import 'package:domain/domain.dart';
import 'package:test/test.dart';

import 'support/samples.dart';

void main() {
  test('gain and loss use a 3 m noise threshold', () {
    final samples = [
      sample(
        sequence: 0,
        timestampEpochMs: 0,
        movingElapsedMs: 0,
        latitude: 0,
        longitude: 0,
        distanceDeltaMeters: 0,
        cumulativeDistanceMeters: 0,
        altitude: 100,
      ),
      sample(
        sequence: 1,
        timestampEpochMs: 1000,
        movingElapsedMs: 1000,
        latitude: 0,
        longitude: 0,
        distanceDeltaMeters: 0,
        cumulativeDistanceMeters: 0,
        altitude: 102, // below 3 m, ignored
      ),
      sample(
        sequence: 2,
        timestampEpochMs: 2000,
        movingElapsedMs: 2000,
        latitude: 0,
        longitude: 0,
        distanceDeltaMeters: 0,
        cumulativeDistanceMeters: 0,
        altitude: 104, // +4 from 100
      ),
      sample(
        sequence: 3,
        timestampEpochMs: 3000,
        movingElapsedMs: 3000,
        latitude: 0,
        longitude: 0,
        distanceDeltaMeters: 0,
        cumulativeDistanceMeters: 0,
        altitude: 101, // -3 from 104
      ),
    ];

    final summary = computeElevationSummary(samples);
    expect(summary.hasElevationData, isTrue);
    expect(summary.gainMeters, 4);
    expect(summary.lossMeters, 3);
  });

  test('no altitude samples leave gain and loss null', () {
    final samples = [
      sample(
        sequence: 0,
        timestampEpochMs: 0,
        movingElapsedMs: 0,
        latitude: 0,
        longitude: 0,
        distanceDeltaMeters: 0,
        cumulativeDistanceMeters: 0,
      ),
    ];
    final summary = computeElevationSummary(samples);
    expect(summary.hasElevationData, isFalse);
    expect(summary.gainMeters, isNull);
    expect(summary.lossMeters, isNull);
  });
}
