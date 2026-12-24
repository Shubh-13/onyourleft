import 'package:domain/domain.dart';
import 'package:test/test.dart';

import 'support/samples.dart';

void main() {
  test('gain and loss ignore GPS altitude that keeps jumping', () {
    final samples = [
      for (var i = 0; i < 40; i++)
        sample(
          sequence: i,
          timestampEpochMs: i * 1000,
          movingElapsedMs: i * 1000,
          latitude: 0,
          longitude: 0,
          distanceDeltaMeters: 0,
          cumulativeDistanceMeters: 0,
          altitude: i.isEven ? 948 : 920,
        ),
    ];

    final summary = computeElevationSummary(samples);
    expect(summary.hasElevationData, isTrue);
    expect(summary.gainMeters, lessThan(8));
    expect(summary.lossMeters, lessThan(8));
  });

  test('a sustained climb still counts as elevation gain', () {
    final samples = [
      for (var i = 0; i < 40; i++)
        sample(
          sequence: i,
          timestampEpochMs: i * 1000,
          movingElapsedMs: i * 1000,
          latitude: 0,
          longitude: 0,
          distanceDeltaMeters: 0,
          cumulativeDistanceMeters: 0,
          altitude: 100 + i * 0.5,
        ),
    ];

    final summary = computeElevationSummary(samples);
    expect(summary.hasElevationData, isTrue);
    expect(summary.gainMeters, greaterThan(8));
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

  test('graph smoothing flattens GPS altitude spikes', () {
    final smoothed = smoothElevationSeries([
      100,
      100.4,
      118,
      100.2,
      100.1,
      101,
      100.3,
    ]);
    expect(smoothed, isNotEmpty);
    expect(smoothed.reduce((a, b) => a > b ? a : b), lessThan(110));
    expect(
      (smoothed.last - smoothed.first).abs(),
      lessThan(elevationNoiseThresholdMeters),
    );
  });

  test('graph smoothing flattens altitude that keeps jumping', () {
    final smoothed = smoothElevationSeries([
      for (var i = 0; i < 40; i++) i.isEven ? 948.0 : 920.0,
    ]);
    expect(smoothed, isNotEmpty);
    final min = smoothed.reduce((a, b) => a < b ? a : b);
    final max = smoothed.reduce((a, b) => a > b ? a : b);
    expect(max - min, lessThan(8));
  });
}
