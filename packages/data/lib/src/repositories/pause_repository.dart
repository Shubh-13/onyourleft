import 'package:domain/domain.dart';
import 'package:drift/drift.dart';

import '../database/activity_database.dart';
import '../mapping/row_mappers.dart';

/// Pause interval reads and test/seed inserts.
class PauseRepository {
  PauseRepository(this._db);

  final ActivityDatabase _db;

  Future<void> insertInterval({
    required String activityId,
    required PauseInterval interval,
  }) {
    return _db.into(_db.pauseIntervals).insert(
          PauseIntervalsCompanion.insert(
            activityId: activityId,
            pausedAtEpochMs: interval.pausedAtEpochMs,
            resumedAtEpochMs: Value(interval.resumedAtEpochMs),
          ),
        );
  }

  Future<List<PauseInterval>> listByActivity(String activityId) async {
    final rows = await (_db.select(_db.pauseIntervals)
          ..where((tbl) => tbl.activityId.equals(activityId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.pausedAtEpochMs)]))
        .get();
    return [for (final row in rows) pauseIntervalFromRow(row)];
  }
}
