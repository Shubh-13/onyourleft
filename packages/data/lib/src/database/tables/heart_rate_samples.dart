import 'package:drift/drift.dart';

import 'activities.dart';

/// Optional heart-rate stream. Cadence may differ from GPS.
@DataClassName('HeartRateSampleRow')
@TableIndex(
  name: 'idx_heart_rate_activity_timestamp',
  columns: {#activityId, #timestampEpochMs},
)
class HeartRateSamples extends Table {
  @override
  String get tableName => 'heart_rate_samples';

  IntColumn get id => integer().autoIncrement()();

  TextColumn get activityId =>
      text().references(Activities, #id, onDelete: KeyAction.cascade)();

  IntColumn get timestampEpochMs => integer()();

  IntColumn get bpm => integer()();
}
