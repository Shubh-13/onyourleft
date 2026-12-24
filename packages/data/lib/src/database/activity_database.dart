import 'package:drift/drift.dart';

import 'memory_executor.dart';
import 'pragmas.dart';
import 'schema.dart';
import 'tables/activities.dart';
import 'tables/heart_rate_samples.dart';
import 'tables/location_samples.dart';
import 'tables/pause_intervals.dart';

part 'activity_database.g.dart';

/// Drift database for `activity.db`. Schema version is owned here.
@DriftDatabase(
  tables: [Activities, LocationSamples, HeartRateSamples, PauseIntervals],
)
class ActivityDatabase extends _$ActivityDatabase {
  ActivityDatabase(super.executor);

  /// In-memory executor for tests and the Chrome review target.
  factory ActivityDatabase.memory() {
    return ActivityDatabase(openMemoryExecutor());
  }

  @override
  int get schemaVersion => activitySchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (migrator, from, to) async {
          if (from < 2) {
            await migrator.addColumn(activities, activities.title);
            await migrator.addColumn(activities, activities.notes);
            await migrator.addColumn(activities, activities.mapSnapshotPath);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
          await customStatement(
            'PRAGMA busy_timeout = $activityBusyTimeoutMs;',
          );
        },
      );
}
