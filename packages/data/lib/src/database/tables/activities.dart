import 'package:drift/drift.dart';

/// Activity headers. Summary columns are caches for calendar and detail.
@DataClassName('ActivityRow')
@TableIndex(name: 'idx_activities_status_started', columns: {#status, #startedAtEpochMs})
@TableIndex.sql('''
CREATE UNIQUE INDEX idx_activities_one_active_session
ON activities ((CASE WHEN status IN ('RECORDING', 'PAUSED') THEN 1 END))
''')
class Activities extends Table {
  @override
  String get tableName => 'activities';

  TextColumn get id => text()();

  TextColumn get type => text()();

  TextColumn get status => text()();

  IntColumn get startedAtEpochMs => integer()();

  IntColumn get endedAtEpochMs => integer().nullable()();

  TextColumn get startedTimeZoneId => text()();

  IntColumn get elapsedDurationMs => integer()();

  IntColumn get movingDurationMs => integer()();

  IntColumn get pausedDurationMs => integer()();

  RealColumn get distanceMeters => real()();

  RealColumn get avgPaceSecPerKm => real().nullable()();

  RealColumn get elevationGainMeters => real().nullable()();

  RealColumn get elevationLossMeters => real().nullable()();

  IntColumn get avgHeartRateBpm => integer().nullable()();

  IntColumn get maxHeartRateBpm => integer().nullable()();

  IntColumn get hasElevationData => integer()();

  IntColumn get hasHeartRateData => integer()();

  IntColumn get sampleCount => integer()();

  IntColumn get lastSampleSequence => integer()();

  IntColumn get currentSegmentIndex => integer()();

  IntColumn get updatedAtEpochMs => integer()();

  TextColumn get title => text().nullable()();

  TextColumn get notes => text().nullable()();

  TextColumn get mapSnapshotPath => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
