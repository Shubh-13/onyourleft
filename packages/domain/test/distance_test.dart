import 'package:domain/domain.dart';
import 'package:test/test.dart';

import 'support/samples.dart';

void main() {
  test('first sample of a segment has distanceDelta 0', () {
    final first = buildAcceptedSample(
      fix: fix(timestampEpochMs: 1000, latitude: 0, longitude: 0),
      sequence: 0,
      segmentIndex: 0,
      movingElapsedMs: 0,
      previous: null,
    );
    expect(first.distanceDeltaMeters, 0);
    expect(first.cumulativeDistanceMeters, 0);
  });

  test('pause gaps are excluded from distance', () {
    final first = buildAcceptedSample(
      fix: fix(
        timestampEpochMs: 1000,
        latitude: 0,
        longitude: 0,
        accuracy: 1,
      ),
      sequence: 0,
      segmentIndex: 0,
      movingElapsedMs: 0,
      previous: null,
    );
    final second = buildAcceptedSample(
      fix: fix(
        timestampEpochMs: 2000,
        latitude: 0.00003,
        longitude: 0,
        accuracy: 1,
      ),
      sequence: 1,
      segmentIndex: 0,
      movingElapsedMs: 1000,
      previous: first,
    );
    expect(second.distanceDeltaMeters, greaterThan(0));

    // Resume far away after a pause. New segment must not add the jump.
    final resumed = buildAcceptedSample(
      fix: fix(timestampEpochMs: 10000, latitude: 0.01, longitude: 0),
      sequence: 2,
      segmentIndex: 1,
      movingElapsedMs: 2000,
      previous: second,
    );
    expect(resumed.distanceDeltaMeters, 0);
    expect(resumed.cumulativeDistanceMeters, second.cumulativeDistanceMeters);
  });

  test('near-stationary accepted fixes are stored with zero delta', () {
    final first = buildAcceptedSample(
      fix: fix(timestampEpochMs: 1000, latitude: 0, longitude: 0),
      sequence: 0,
      segmentIndex: 0,
      movingElapsedMs: 0,
      previous: null,
    );
    final jitter = buildAcceptedSample(
      fix: fix(timestampEpochMs: 2000, latitude: 0.000001, longitude: 0),
      sequence: 1,
      segmentIndex: 0,
      movingElapsedMs: 1000,
      previous: first,
    );
    expect(jitter.distanceDeltaMeters, 0);
    expect(jitter.cumulativeDistanceMeters, 0);
    expect(jitter.sequence, 1);
    expect(jitter.latitude, first.latitude);
    expect(jitter.longitude, first.longitude);
  });

  test('movement smaller than GPS accuracy is stored with zero delta', () {
    final first = buildAcceptedSample(
      fix: fix(timestampEpochMs: 1000, latitude: 0, longitude: 0, accuracy: 8),
      sequence: 0,
      segmentIndex: 0,
      movingElapsedMs: 0,
      previous: null,
    );
    final jitter = buildAcceptedSample(
      fix: fix(
        timestampEpochMs: 2000,
        latitude: 0.00003,
        longitude: 0,
        accuracy: 8,
      ),
      sequence: 1,
      segmentIndex: 0,
      movingElapsedMs: 1000,
      previous: first,
    );
    expect(jitter.distanceDeltaMeters, 0);
    expect(jitter.cumulativeDistanceMeters, 0);
    expect(jitter.latitude, first.latitude);
    expect(jitter.longitude, first.longitude);
  });

  test('cumulativeDistanceMeters is monotonic non-decreasing', () {
    LocationSample? previous;
    var cumulative = 0.0;
    for (var i = 0; i < 5; i++) {
      final next = buildAcceptedSample(
        fix: fix(
          timestampEpochMs: 1000 + i * 1000,
          latitude: i * 0.00003,
          longitude: 0,
          accuracy: 1,
        ),
        sequence: i,
        segmentIndex: 0,
        movingElapsedMs: i * 1000,
        previous: previous,
      );
      expect(next.cumulativeDistanceMeters, greaterThanOrEqualTo(cumulative));
      cumulative = next.cumulativeDistanceMeters;
      previous = next;
    }
    expect(cumulative, greaterThan(0));
  });
}
