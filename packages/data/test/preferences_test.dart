import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/open_test_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('preferences expose starting defaults', () async {
    final prefs = await ActivityPreferences.open();

    expect(prefs.unitSystem, UnitSystem.metric);
    expect(prefs.splitKind, SplitKind.distance);
    expect(prefs.splitDistanceMeters, 1000);
    expect(prefs.splitDurationMs, 60000);
    expect(prefs.keepScreenOnDuringRecording, isFalse);
    expect(prefs.accentColorHex, '#3DDC97');
  });

  test('changing split prefs does not rewrite historical activities', () async {
    final db = openTestDatabase();
    addTearDown(db.close);
    final seeded = await DebugSeed(db).insertCompletedRun(
      includeHeartRate: false,
    );

    final prefs = await ActivityPreferences.open();
    await prefs.setSplitKind(SplitKind.time);
    await prefs.setSplitDistanceMeters(400);
    await prefs.setSplitDurationMs(120000);
    await prefs.setUnitSystem(UnitSystem.imperial);
    await prefs.setAccentColorHex('#112233');

    final loaded = await ActivityRepository(db).getById(seeded.id);
    expect(loaded!.distanceMeters, seeded.distanceMeters);
    expect(loaded.sampleCount, seeded.sampleCount);
    expect(loaded.updatedAtEpochMs, seeded.updatedAtEpochMs);
    expect(prefs.splitDistanceMeters, 400);
    expect(prefs.splitDurationMs, 120000);
    expect(prefs.accentColorHex, '#112233');
  });
}
