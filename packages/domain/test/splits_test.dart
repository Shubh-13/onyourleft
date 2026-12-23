import 'package:domain/domain.dart';
import 'package:test/test.dart';

import 'support/samples.dart';

void main() {
  final track = [
    splitSample(
      timestampEpochMs: 0,
      movingElapsedMs: 0,
      cumulativeDistanceMeters: 0,
    ),
    splitSample(
      timestampEpochMs: 300000,
      movingElapsedMs: 300000,
      cumulativeDistanceMeters: 1000,
    ),
    splitSample(
      timestampEpochMs: 620000,
      movingElapsedMs: 620000,
      cumulativeDistanceMeters: 2100,
    ),
  ];

  test('empty or single-point tracks yield an empty list', () {
    expect(
      computeSplits(
        samples: const [],
        interval: const SplitInterval.distance(1000),
        direction: SplitDirection.timePerDistance,
      ),
      isEmpty,
    );
    expect(
      computeSplits(
        samples: [track.first],
        interval: const SplitInterval.time(60000),
        direction: SplitDirection.distancePerTime,
      ),
      isEmpty,
    );
  });

  test('time-per-distance interpolates crossings and keeps a partial last split', () {
    final splits = computeSplits(
      samples: track,
      interval: const SplitInterval.distance(1000),
      direction: SplitDirection.timePerDistance,
    );

    expect(splits, hasLength(3));
    expect(splits[0].partial, isFalse);
    expect(splits[0].distanceMeters, closeTo(1000, 1e-6));
    expect(splits[0].durationMs, 300000);
    expect(splits[0].paceSecPerKm, closeTo(300, 1e-6));

    // 2000 m falls 1000/1100 of the way from sample 1 to sample 2.
    const fraction = 1000 / 1100;
    final crossingMs = (300000 + fraction * 320000).round();
    expect(splits[1].partial, isFalse);
    expect(splits[1].distanceMeters, closeTo(1000, 1e-6));
    expect(splits[1].durationMs, crossingMs - 300000);
    expect(splits[1].endMovingElapsedMs, crossingMs);

    expect(splits[2].partial, isTrue);
    expect(splits[2].distanceMeters, closeTo(100, 1e-6));
    expect(splits[2].endCumulativeDistanceMeters, 2100);
    expect(splits[2].durationMs, 620000 - crossingMs);
  });

  test('distance-per-time interpolates crossings and keeps a partial last split', () {
    final splits = computeSplits(
      samples: track,
      interval: const SplitInterval.time(300000),
      direction: SplitDirection.distancePerTime,
    );

    expect(splits, hasLength(3));
    expect(splits[0].partial, isFalse);
    expect(splits[0].durationMs, 300000);
    expect(splits[0].distanceMeters, closeTo(1000, 1e-6));

    // 600000 ms falls 300000/320000 of the way from sample 1 to sample 2.
    const fraction = 300000 / 320000;
    final crossingMeters = 1000 + fraction * 1100;
    expect(splits[1].partial, isFalse);
    expect(splits[1].durationMs, 300000);
    expect(splits[1].distanceMeters, closeTo(crossingMeters - 1000, 1e-6));
    expect(splits[1].endCumulativeDistanceMeters, closeTo(crossingMeters, 1e-6));

    expect(splits[2].partial, isTrue);
    expect(splits[2].durationMs, 20000);
    expect(splits[2].endMovingElapsedMs, 620000);
    expect(
      splits[2].distanceMeters,
      closeTo(2100 - crossingMeters, 1e-6),
    );
  });

  test('custom distance and time intervals are supported', () {
    final distanceSplits = computeSplits(
      samples: track,
      interval: const SplitInterval.distance(400),
      direction: SplitDirection.timePerDistance,
    );
    expect(distanceSplits, hasLength(6));
    expect(distanceSplits.take(5).every((split) => !split.partial), isTrue);
    expect(distanceSplits.last.partial, isTrue);
    expect(distanceSplits.last.distanceMeters, closeTo(100, 1e-6));

    final timeSplits = computeSplits(
      samples: track,
      interval: const SplitInterval.time(120000),
      direction: SplitDirection.distancePerTime,
    );
    expect(timeSplits, hasLength(6));
    expect(timeSplits.take(5).every((split) => split.durationMs == 120000), isTrue);
    expect(timeSplits.last.partial, isTrue);
    expect(timeSplits.last.durationMs, 20000);
  });

  test('exact interval multiples do not add an empty trailing split', () {
    final even = [
      splitSample(
        timestampEpochMs: 0,
        movingElapsedMs: 0,
        cumulativeDistanceMeters: 0,
      ),
      splitSample(
        timestampEpochMs: 600000,
        movingElapsedMs: 600000,
        cumulativeDistanceMeters: 2000,
      ),
    ];
    final splits = computeSplits(
      samples: even,
      interval: const SplitInterval.distance(1000),
      direction: SplitDirection.timePerDistance,
    );
    expect(splits, hasLength(2));
    expect(splits.every((split) => !split.partial), isTrue);

    final timeSplits = computeSplits(
      samples: even,
      interval: const SplitInterval.time(300000),
      direction: SplitDirection.distancePerTime,
    );
    expect(timeSplits, hasLength(2));
    expect(timeSplits.every((split) => !split.partial), isTrue);
  });

  test('matching direction and interval produce different bucket axes', () {
    // Pace is uneven, so 500 m buckets and 100 s buckets cannot share
    // boundaries even though both intervals cover the same track.
    final uneven = [
      splitSample(
        timestampEpochMs: 0,
        movingElapsedMs: 0,
        cumulativeDistanceMeters: 0,
      ),
      splitSample(
        timestampEpochMs: 100000,
        movingElapsedMs: 100000,
        cumulativeDistanceMeters: 400,
      ),
      splitSample(
        timestampEpochMs: 250000,
        movingElapsedMs: 250000,
        cumulativeDistanceMeters: 1400,
      ),
      splitSample(
        timestampEpochMs: 400000,
        movingElapsedMs: 400000,
        cumulativeDistanceMeters: 1800,
      ),
    ];

    final timePerDistance = computeSplits(
      samples: uneven,
      interval: const SplitInterval.distance(500),
      direction: SplitDirection.timePerDistance,
    );
    final distancePerTime = computeSplits(
      samples: uneven,
      interval: const SplitInterval.time(100000),
      direction: SplitDirection.distancePerTime,
    );

    expect(timePerDistance, hasLength(4));
    expect(timePerDistance[0].partial, isFalse);
    expect(timePerDistance[0].distanceMeters, closeTo(500, 1e-6));
    expect(timePerDistance[0].durationMs, isNot(100000));
    expect(timePerDistance[1].distanceMeters, closeTo(500, 1e-6));
    expect(timePerDistance[2].distanceMeters, closeTo(500, 1e-6));
    expect(timePerDistance.last.partial, isTrue);
    expect(timePerDistance.last.distanceMeters, closeTo(300, 1e-6));
    expect(timePerDistance.last.endCumulativeDistanceMeters, 1800);

    expect(distancePerTime, hasLength(4));
    expect(distancePerTime.every((split) => !split.partial), isTrue);
    expect(distancePerTime[0].durationMs, 100000);
    expect(distancePerTime[0].distanceMeters, closeTo(400, 1e-6));
    expect(distancePerTime[1].durationMs, 100000);
    expect(distancePerTime[2].durationMs, 100000);
    expect(distancePerTime.last.durationMs, 100000);
    expect(distancePerTime.last.endMovingElapsedMs, 400000);
    expect(distancePerTime.last.distanceMeters, isNot(closeTo(300, 1e-6)));

    expect(
      timePerDistance.map((split) => split.endCumulativeDistanceMeters).toList(),
      isNot(
        equals(
          distancePerTime
              .map((split) => split.endCumulativeDistanceMeters)
              .toList(),
        ),
      ),
    );
    expect(
      timePerDistance.map((split) => split.endMovingElapsedMs).toList(),
      isNot(
        equals(
          distancePerTime.map((split) => split.endMovingElapsedMs).toList(),
        ),
      ),
    );
  });

  test('swapping direction with a mismatched interval throws', () {
    expect(
      () => computeSplits(
        samples: track,
        interval: const SplitInterval.distance(1000),
        direction: SplitDirection.timePerDistance,
      ),
      returnsNormally,
    );
    expect(
      () => computeSplits(
        samples: track,
        interval: const SplitInterval.time(300000),
        direction: SplitDirection.distancePerTime,
      ),
      returnsNormally,
    );

    expect(
      () => computeSplits(
        samples: track,
        interval: const SplitInterval.distance(1000),
        direction: SplitDirection.distancePerTime,
      ),
      throwsArgumentError,
    );
    expect(
      () => computeSplits(
        samples: track,
        interval: const SplitInterval.time(300000),
        direction: SplitDirection.timePerDistance,
      ),
      throwsArgumentError,
    );
  });

  test('tiny intervals that would exceed the split cap throw', () {
    expect(
      () => computeSplits(
        samples: track,
        interval: const SplitInterval.distance(0.1),
        direction: SplitDirection.timePerDistance,
      ),
      throwsArgumentError,
    );
    expect(
      () => computeSplits(
        samples: track,
        interval: const SplitInterval.time(1),
        direction: SplitDirection.distancePerTime,
      ),
      throwsArgumentError,
    );
  });
}
