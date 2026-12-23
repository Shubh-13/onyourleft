import 'package:drift/drift.dart';
import 'package:drift/native.dart';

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

  /// In-memory executor for tests. Foreign keys and busy timeout still apply.
  factory ActivityDatabase.memory() {
    return ActivityDatabase(
      NativeDatabase.memory(setup: configureActivityConnection),
    );
  }

  @override
  int get schemaVersion => activitySchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
          await customStatement(
            'PRAGMA busy_timeout = $activityBusyTimeoutMs;',
          );
        },
      );
}
