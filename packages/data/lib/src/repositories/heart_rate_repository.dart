import 'package:domain/domain.dart';
import 'package:drift/drift.dart';

import '../database/activity_database.dart';
import '../mapping/row_mappers.dart';
import '../projections/sample_projections.dart';

/// Heart-rate reads and test/seed inserts.
class HeartRateRepository {
  HeartRateRepository(this._db);

  final ActivityDatabase _db;

  Future<void> insertSample({
    required String activityId,
    required HeartRateSample sample,
  }) {
    return _db.into(_db.heartRateSamples).insert(
          HeartRateSamplesCompanion.insert(
            activityId: activityId,
            timestampEpochMs: sample.timestampEpochMs,
            bpm: sample.bpm,
          ),
        );
  }

  Future<void> insertSamples({
    required String activityId,
    required List<HeartRateSample> samples,
  }) async {
    await _db.batch((batch) {
      batch.insertAll(_db.heartRateSamples, [
        for (final sample in samples)
          HeartRateSamplesCompanion.insert(
            activityId: activityId,
            timestampEpochMs: sample.timestampEpochMs,
            bpm: sample.bpm,
          ),
      ]);
    });
  }

  Future<List<HeartRateSample>> listByActivity(String activityId) async {
    final rows = await (_db.select(_db.heartRateSamples)
          ..where((tbl) => tbl.activityId.equals(activityId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.timestampEpochMs)]))
        .get();
    return [for (final row in rows) heartRateSampleFromRow(row)];
  }

  Future<List<HeartRateGraphPoint>> graph(String activityId) async {
    final samples = _db.heartRateSamples;
    final query = _db.selectOnly(samples)
      ..addColumns([samples.timestampEpochMs, samples.bpm])
      ..where(samples.activityId.equals(activityId))
      ..orderBy([OrderingTerm.asc(samples.timestampEpochMs)]);
    final rows = await query.get();
    return [
      for (final row in rows)
        HeartRateGraphPoint(
          timestampEpochMs: row.read(samples.timestampEpochMs)!,
          bpm: row.read(samples.bpm)!,
        ),
    ];
  }
}
