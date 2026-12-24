import 'package:domain/domain.dart';
import 'package:test/test.dart';

import 'support/samples.dart';

void main() {
  late GpsFilter runFilter;
  late GpsFilter walkFilter;

  setUp(() {
    runFilter = GpsFilter(activityType: ActivityType.run);
    walkFilter = GpsFilter(activityType: ActivityType.walk);
  });

  test('ignores fixes until accuracy lock and a settled warmup cluster', () {
    final unlocked = runFilter.consider(
      fix(timestampEpochMs: 1000, latitude: 12.97, longitude: 77.59, accuracy: 20.1),
    );
    expect(unlocked.accepted, isFalse);
    expect(unlocked.reason, GpsRejectReason.unlocked);
    expect(runFilter.isLocked, isFalse);

    expect(
      runFilter
          .consider(
            fix(timestampEpochMs: 2000, latitude: 12.97, longitude: 77.59, accuracy: 20),
          )
          .accepted,
      isFalse,
    );
    expect(
      runFilter
          .consider(
            fix(timestampEpochMs: 3000, latitude: 12.97, longitude: 77.59, accuracy: 20),
          )
          .accepted,
      isFalse,
    );
    expect(runFilter.isLocked, isFalse);

    final locked = runFilter.consider(
      fix(timestampEpochMs: 4000, latitude: 12.97, longitude: 77.59, accuracy: 20),
    );
    expect(locked.accepted, isTrue);
    expect(runFilter.isLocked, isTrue);
  });

  test('warmup stays unlocked while early fixes wander beyond the cluster', () {
    expect(
      runFilter
          .consider(fix(timestampEpochMs: 1000, latitude: 12.97, longitude: 77.59))
          .accepted,
      isFalse,
    );
    expect(
      runFilter
          .consider(
            fix(timestampEpochMs: 2000, latitude: 12.9704, longitude: 77.59),
          )
          .accepted,
      isFalse,
    );
    expect(runFilter.isLocked, isFalse);

    lock(runFilter, startMs: 3000);
    expect(runFilter.isLocked, isTrue);
  });

  test('after lock, rejects accuracy > 25 m and accepts 25 m', () {
    lock(runFilter);

    final rejected = runFilter.consider(
      fix(
        timestampEpochMs: 5000,
        latitude: 12.97001,
        longitude: 77.59,
        accuracy: 25.1,
      ),
    );
    expect(rejected.accepted, isFalse);
    expect(rejected.reason, GpsRejectReason.accuracy);

    final accepted = runFilter.consider(
      fix(
        timestampEpochMs: 6000,
        latitude: 12.97001,
        longitude: 77.59,
        accuracy: 25,
      ),
    );
    expect(accepted.accepted, isTrue);
  });

  test('rejects implied speed above 12 m/s for run', () {
    lock(runFilter, latitude: 0, longitude: 0, accuracy: 5);
    // ~111 m in 1 s is far above 12 m/s.
    final decision = runFilter.consider(
      fix(timestampEpochMs: 4000, latitude: 0.001, longitude: 0, accuracy: 5),
    );
    expect(decision.accepted, isFalse);
    expect(decision.reason, GpsRejectReason.speed);
  });

  test('rejects implied speed above 6 m/s for walk', () {
    lock(walkFilter, latitude: 0, longitude: 0, accuracy: 5);
    // ~8.3 m north in 1 s is above 6 m/s and below 12 m/s.
    final decision = walkFilter.consider(
      fix(timestampEpochMs: 4000, latitude: 0.000075, longitude: 0, accuracy: 5),
    );
    expect(decision.accepted, isFalse);
    expect(decision.reason, GpsRejectReason.speed);

    final runDecision = GpsFilter(activityType: ActivityType.run);
    lock(runDecision, latitude: 0, longitude: 0, accuracy: 5);
    expect(
      runDecision
          .consider(
            fix(
              timestampEpochMs: 4000,
              latitude: 0.000075,
              longitude: 0,
              accuracy: 5,
            ),
          )
          .accepted,
      isTrue,
    );
  });

  test('drops mock locations', () {
    final decision = runFilter.consider(
      fix(
        timestampEpochMs: 1000,
        latitude: 12.97,
        longitude: 77.59,
        accuracy: 5,
        isMock: true,
      ),
    );
    expect(decision.accepted, isFalse);
    expect(decision.reason, GpsRejectReason.mock);
    expect(runFilter.isLocked, isFalse);
  });

  test('drops stale timestamps and non-monotonic clocks', () {
    lock(runFilter, startMs: 2000);

    final olderWallClock = runFilter.consider(
      fix(
        timestampEpochMs: 4000,
        latitude: 12.97001,
        longitude: 77.59,
        accuracy: 5,
        elapsedRealtimeNanos: 5000000000,
      ),
    );
    expect(olderWallClock.reason, GpsRejectReason.stale);

    final olderMonotonic = runFilter.consider(
      fix(
        timestampEpochMs: 5000,
        latitude: 12.97001,
        longitude: 77.59,
        accuracy: 5,
        elapsedRealtimeNanos: 4000000000,
      ),
    );
    expect(olderMonotonic.reason, GpsRejectReason.stale);
  });

  test('accepts a plausible run step after lock', () {
    lock(runFilter, latitude: 0, longitude: 0, accuracy: 5);
    // ~3.3 m in 1 s is a normal run pace.
    final decision = runFilter.consider(
      fix(timestampEpochMs: 4000, latitude: 0.00003, longitude: 0, accuracy: 5),
    );
    expect(decision.accepted, isTrue);
  });
}

void lock(
  GpsFilter filter, {
  int startMs = 1000,
  double latitude = 12.97,
  double longitude = 77.59,
  double accuracy = 8,
}) {
  for (var i = 0; i < gpsWarmupFixCount; i++) {
    filter.consider(
      fix(
        timestampEpochMs: startMs + i * 1000,
        latitude: latitude,
        longitude: longitude,
        accuracy: accuracy,
      ),
    );
  }
}
