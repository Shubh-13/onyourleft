import 'package:drift/drift.dart';

import 'activities.dart';

/// Pause intervals. [resumedAtEpochMs] is null while the session is paused.
@DataClassName('PauseIntervalRow')
@TableIndex(
  name: 'idx_pause_activity_paused_at',
  columns: {#activityId, #pausedAtEpochMs},
)
class PauseIntervals extends Table {
  @override
  String get tableName => 'pause_intervals';

  IntColumn get id => integer().autoIncrement()();

  TextColumn get activityId =>
      text().references(Activities, #id, onDelete: KeyAction.cascade)();

  IntColumn get pausedAtEpochMs => integer()();

  IntColumn get resumedAtEpochMs => integer().nullable()();
}
