import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/sql_recorder.dart';

void main() {
  late SqlRecorder recorder;
  late ActivityDatabase db;
  late SampleRepository samples;
  late HeartRateRepository heartRates;

  setUp(() async {
    recorder = SqlRecorder();
    db = ActivityDatabase(
      NativeDatabase.memory(setup: configureActivityConnection)
          .interceptWith(recorder),
    );
    samples = SampleRepository(db);
    heartRates = HeartRateRepository(db);

    await ActivityRepository(db).insertActivity(
      Activity(
        id: 'proj-1',
        type: ActivityType.run,
        status: ActivityStatus.completed,
        startedAtEpochMs: 1000,
        endedAtEpochMs: 3000,
        startedTimeZoneId: 'UTC',
        elapsedDurationMs: 2000,
        movingDurationMs: 2000,
        pausedDurationMs: 0,
        distanceMeters: 12,
        hasElevationData: true,
        hasHeartRateData: true,
        sampleCount: 2,
        lastSampleSequence: 1,
        currentSegmentIndex: 0,
        updatedAtEpochMs: 3000,
      ),
    );
    await samples.insertLocationSamples(
      activityId: 'proj-1',
      samples: const [
        LocationSample(
          sequence: 0,
          segmentIndex: 0,
          timestampEpochMs: 1000,
          elapsedRealtimeNanos: 1,
          movingElapsedMs: 0,
          latitude: 12.97,
          longitude: 77.59,
          altitudeMeters: 920,
          speedMps: 3.0,
          distanceDeltaMeters: 0,
          cumulativeDistanceMeters: 0,
        ),
        LocationSample(
          sequence: 1,
          segmentIndex: 1,
          timestampEpochMs: 3000,
          elapsedRealtimeNanos: 2,
          movingElapsedMs: 2000,
          latitude: 12.98,
          longitude: 77.60,
          speedMps: 3.2,
          distanceDeltaMeters: 12,
          cumulativeDistanceMeters: 12,
        ),
      ],
    );
    await heartRates.insertSample(
      activityId: 'proj-1',
      sample: const HeartRateSample(timestampEpochMs: 1500, bpm: 142),
    );
    recorder.statements.clear();
  });

  tearDown(() => db.close());

  test('map projection returns only map fields and selects those columns',
      () async {
    final points = await samples.mapTrack('proj-1');
    expect(points, hasLength(2));
    expect(points.first.segmentIndex, 0);
    expect(points.first.latitude, 12.97);
    expect(points.first.longitude, 77.59);
    expect(points.last.segmentIndex, 1);

    final sql = recorder.statements.single.toLowerCase();
    expect(sql, contains('segmentindex'));
    expect(sql, contains('latitude'));
    expect(sql, contains('longitude'));
    expect(sql, isNot(contains('altitudemeters')));
    expect(sql, isNot(contains('horizontalaccuracymeters')));
    expect(sql, isNot(contains('select *')));
  });

  test('split projection returns ordered split columns only', () async {
    final rows = await samples.splitProjection('proj-1');
    expect(rows.map((row) => row.sequence), [0, 1]);
    expect(rows.last.movingElapsedMs, 2000);
    expect(rows.last.cumulativeDistanceMeters, 12);
    expect(rows.last.timestampEpochMs, 3000);

    final sql = recorder.statements.single.toLowerCase();
    expect(sql, contains('sequence'));
    expect(sql, contains('movingelapsedms'));
    expect(sql, contains('cumulativedistancemeters'));
    expect(sql, contains('timestampepochms'));
    expect(sql, isNot(contains('latitude')));
    expect(sql, isNot(contains('select *')));
  });

  test('pace and elevation graphs select their series columns', () async {
    final pace = await samples.paceGraph('proj-1');
    expect(pace, hasLength(2));
    expect(pace.last.speedMps, 3.2);
    final paceSql = recorder.statements.single.toLowerCase();
    expect(paceSql, contains('movingelapsedms'));
    expect(paceSql, contains('cumulativedistancemeters'));
    expect(paceSql, contains('speedmps'));
    expect(paceSql, isNot(contains('latitude')));

    recorder.statements.clear();
    final elevation = await samples.elevationGraph('proj-1');
    expect(elevation, hasLength(1));
    expect(elevation.single.altitudeMeters, 920);
    final elevationSql = recorder.statements.single.toLowerCase();
    expect(elevationSql, contains('altitudemeters'));
    expect(elevationSql, contains('movingelapsedms'));
    expect(elevationSql, isNot(contains('longitude')));
  });

  test('heart rate graph returns timestamp and bpm', () async {
    final points = await heartRates.graph('proj-1');
    expect(points, hasLength(1));
    expect(points.single.timestampEpochMs, 1500);
    expect(points.single.bpm, 142);

    final sql = recorder.statements.single.toLowerCase();
    expect(sql, contains('timestampepochms'));
    expect(sql, contains('bpm'));
    expect(sql, isNot(contains('select *')));
  });
}
