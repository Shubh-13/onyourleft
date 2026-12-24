import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/open_test_database.dart';

void main() {
  late ActivityDatabase db;
  late ActivityRepository activities;
  late SampleRepository samples;

  setUp(() {
    db = openTestDatabase();
    activities = ActivityRepository(db);
    samples = SampleRepository(db);
  });

  tearDown(() => db.close());

  test('location samples are unique on activityId and sequence', () async {
    await activities.startActivity(
      id: 'run-unique',
      type: ActivityType.run,
      startedAtEpochMs: 1000,
      startedTimeZoneId: 'UTC',
    );
    const sample = LocationSample(
      sequence: 0,
      segmentIndex: 0,
      timestampEpochMs: 1000,
      elapsedRealtimeNanos: 1000000000,
      movingElapsedMs: 0,
      latitude: 12.97,
      longitude: 77.59,
      distanceDeltaMeters: 0,
      cumulativeDistanceMeters: 0,
    );
    await samples.insertLocationSample(activityId: 'run-unique', sample: sample);
    await expectLater(
      samples.insertLocationSample(activityId: 'run-unique', sample: sample),
      throwsA(anything),
    );
  });

  test('cascade delete removes child rows', () async {
    await activities.startActivity(
      id: 'run-1',
      type: ActivityType.run,
      startedAtEpochMs: 1000,
      startedTimeZoneId: 'UTC',
    );
    await samples.insertLocationSample(
      activityId: 'run-1',
      sample: const LocationSample(
        sequence: 0,
        segmentIndex: 0,
        timestampEpochMs: 1000,
        elapsedRealtimeNanos: 1000000000,
        movingElapsedMs: 0,
        latitude: 12.97,
        longitude: 77.59,
        distanceDeltaMeters: 0,
        cumulativeDistanceMeters: 0,
      ),
    );
    await HeartRateRepository(db).insertSample(
      activityId: 'run-1',
      sample: const HeartRateSample(timestampEpochMs: 1000, bpm: 140),
    );
    await PauseRepository(db).insertInterval(
      activityId: 'run-1',
      interval: const PauseInterval(pausedAtEpochMs: 2000),
    );

    await activities.deleteActivity('run-1');

    expect(await activities.getById('run-1'), isNull);
    expect(await samples.listByActivity('run-1'), isEmpty);
    expect(await HeartRateRepository(db).listByActivity('run-1'), isEmpty);
    expect(await PauseRepository(db).listByActivity('run-1'), isEmpty);
  });

  test('at most one activity may be RECORDING or PAUSED', () async {
    await activities.startActivity(
      id: 'active-1',
      type: ActivityType.run,
      startedAtEpochMs: 1000,
      startedTimeZoneId: 'UTC',
    );

    await expectLater(
      activities.startActivity(
        id: 'active-2',
        type: ActivityType.walk,
        startedAtEpochMs: 2000,
        startedTimeZoneId: 'UTC',
      ),
      throwsA(anything),
    );

    final paused = (await activities.getById('active-1'))!.copyWith(
      status: ActivityStatus.paused,
    );
    await activities.updateActivity(paused);

    await expectLater(
      activities.startActivity(
        id: 'active-3',
        type: ActivityType.run,
        startedAtEpochMs: 3000,
        startedTimeZoneId: 'UTC',
      ),
      throwsA(anything),
    );

    expect((await activities.findInProgress())!.id, 'active-1');
  });

  test('calendar range query returns completed headers without samples',
      () async {
    await activities.insertActivity(
      _completed(
        id: 'in-range',
        startedAtEpochMs: 5000,
      ),
    );
    await activities.insertActivity(
      _completed(
        id: 'out-of-range',
        startedAtEpochMs: 9000,
      ),
    );
    await activities.startActivity(
      id: 'still-recording',
      type: ActivityType.run,
      startedAtEpochMs: 5500,
      startedTimeZoneId: 'UTC',
    );

    final range = await activities.listCompletedInRange(
      startEpochMs: 4000,
      endEpochMs: 8000,
    );
    expect(range.map((activity) => activity.id), ['in-range']);
    expect(await samples.listByActivity('in-range'), isEmpty);

    final recents = await activities.listCompletedRecents();
    expect(recents.map((activity) => activity.id), ['out-of-range', 'in-range']);
  });

  test('metadata title and notes can be updated', () async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    final activities = ActivityRepository(db);
    await activities.insertActivity(
      _completed(id: 'meta-1', startedAtEpochMs: 1000),
    );
    await activities.updateMetadata(
      id: 'meta-1',
      title: 'Evening loop',
      notes: 'Felt easy',
    );
    final loaded = await activities.getById('meta-1');
    expect(loaded?.title, 'Evening loop');
    expect(loaded?.notes, 'Felt easy');
  });
}

Activity _completed({required String id, required int startedAtEpochMs}) {
  return Activity(
    id: id,
    type: ActivityType.run,
    status: ActivityStatus.completed,
    startedAtEpochMs: startedAtEpochMs,
    endedAtEpochMs: startedAtEpochMs + 1000,
    startedTimeZoneId: 'UTC',
    elapsedDurationMs: 1000,
    movingDurationMs: 1000,
    pausedDurationMs: 0,
    distanceMeters: 100,
    hasElevationData: false,
    hasHeartRateData: false,
    sampleCount: 0,
    lastSampleSequence: -1,
    currentSegmentIndex: 0,
    updatedAtEpochMs: startedAtEpochMs + 1000,
  );
}
