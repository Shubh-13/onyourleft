import 'package:domain/domain.dart';
import 'package:drift/drift.dart';

import '../database/activity_database.dart';
import '../mapping/row_mappers.dart';

/// Activity header reads and writes. UI never talks to SQLite directly.
///
/// During an active session the Android service owns sample writes. This
/// repository may insert the starting row when the plugin does not.
class ActivityRepository {
  ActivityRepository(this._db);

  final ActivityDatabase _db;

  /// Inserts a `RECORDING` header so an in-progress session can be recovered.
  Future<Activity> startActivity({
    required String id,
    required ActivityType type,
    required int startedAtEpochMs,
    required String startedTimeZoneId,
  }) async {
    final activity = Activity(
      id: id,
      type: type,
      status: ActivityStatus.recording,
      startedAtEpochMs: startedAtEpochMs,
      startedTimeZoneId: startedTimeZoneId,
      elapsedDurationMs: 0,
      movingDurationMs: 0,
      pausedDurationMs: 0,
      distanceMeters: 0,
      hasElevationData: false,
      hasHeartRateData: false,
      sampleCount: 0,
      lastSampleSequence: -1,
      currentSegmentIndex: 0,
      updatedAtEpochMs: startedAtEpochMs,
    );
    await insertActivity(activity);
    return activity;
  }

  Future<void> insertActivity(Activity activity) {
    return _db.into(_db.activities).insert(activityToCompanion(activity));
  }

  Future<void> updateActivity(Activity activity) {
    return (_db.update(_db.activities)
          ..where((row) => row.id.equals(activity.id)))
        .write(activityToCompanion(activity));
  }

  /// Updates user-editable metadata without rewriting summary caches.
  Future<void> updateMetadata({
    required String id,
    String? title,
    String? notes,
    String? mapSnapshotPath,
  }) {
    return (_db.update(_db.activities)..where((row) => row.id.equals(id))).write(
      ActivitiesCompanion(
        title: Value(title),
        notes: Value(notes),
        mapSnapshotPath: mapSnapshotPath == null
            ? const Value.absent()
            : Value(mapSnapshotPath),
        updatedAtEpochMs: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  Future<Activity?> getById(String id) async {
    final row = await (_db.select(_db.activities)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : activityFromRow(row);
  }

  /// Completed activities newest first. Does not load samples.
  Future<List<Activity>> listCompletedRecents({int limit = 20}) async {
    final rows = await (_db.select(_db.activities)
          ..where((tbl) => tbl.status.equals(ActivityStatus.completed.storageValue))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.startedAtEpochMs)])
          ..limit(limit))
        .get();
    return [for (final row in rows) activityFromRow(row)];
  }

  /// Completed activities whose [Activity.startedAtEpochMs] is in
  /// `[startEpochMs, endEpochMs)`. Does not join or load samples.
  Future<List<Activity>> listCompletedInRange({
    required int startEpochMs,
    required int endEpochMs,
  }) async {
    final rows = await (_db.select(_db.activities)
          ..where(
            (tbl) =>
                tbl.status.equals(ActivityStatus.completed.storageValue) &
                tbl.startedAtEpochMs.isBiggerOrEqualValue(startEpochMs) &
                tbl.startedAtEpochMs.isSmallerThanValue(endEpochMs),
          )
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.startedAtEpochMs)]))
        .get();
    return [for (final row in rows) activityFromRow(row)];
  }

  /// The single `RECORDING` or `PAUSED` row, if any.
  Future<Activity?> findInProgress() async {
    final row = await (_db.select(_db.activities)
          ..where(
            (tbl) =>
                tbl.status.equals(ActivityStatus.recording.storageValue) |
                tbl.status.equals(ActivityStatus.paused.storageValue),
          )
          ..limit(1))
        .getSingleOrNull();
    return row == null ? null : activityFromRow(row);
  }

  /// Deletes the activity. Child samples, heart rate, and pauses cascade.
  Future<void> deleteActivity(String id) {
    return (_db.delete(_db.activities)..where((tbl) => tbl.id.equals(id))).go();
  }

  /// Discards an activity and its child rows. Same cascade as [deleteActivity].
  Future<void> discardActivity(String id) => deleteActivity(id);
}
