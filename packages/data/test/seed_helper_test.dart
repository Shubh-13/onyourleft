import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/open_test_database.dart';

void main() {
  test('seed helper produces a completed activity with a graphable track',
      () async {
    final db = openTestDatabase();
    addTearDown(db.close);

    final seeded = await DebugSeed(db).insertCompletedRun();
    expect(seeded.status, ActivityStatus.completed);
    expect(seeded.hasElevationData, isTrue);
    expect(seeded.hasHeartRateData, isTrue);
    expect(seeded.sampleCount, greaterThanOrEqualTo(30));
    expect(seeded.distanceMeters, greaterThan(0));

    final loaded = await ActivityRepository(db).getById(seeded.id);
    expect(loaded, isNotNull);
    expect(loaded!.status, ActivityStatus.completed);

    final map = await SampleRepository(db).mapTrack(seeded.id);
    final pace = await SampleRepository(db).paceGraph(seeded.id);
    final elevation = await SampleRepository(db).elevationGraph(seeded.id);
    final heart = await HeartRateRepository(db).graph(seeded.id);
    final splits = await SampleRepository(db).splitProjection(seeded.id);

    expect(map.length, seeded.sampleCount);
    expect(pace.length, greaterThanOrEqualTo(30));
    expect(elevation.length, greaterThanOrEqualTo(30));
    expect(heart.length, greaterThanOrEqualTo(10));
    expect(splits.length, seeded.sampleCount);
    expect(map.map((point) => point.segmentIndex).toSet(), containsAll([0, 1]));
  });
}
