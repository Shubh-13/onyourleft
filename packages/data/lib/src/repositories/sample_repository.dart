import 'package:domain/domain.dart';
import 'package:drift/drift.dart';

import '../database/activity_database.dart';
import '../mapping/row_mappers.dart';
import '../projections/sample_projections.dart';

/// Sample projections and test/seed inserts.
///
/// Production recording writes samples from the Android service. Dart inserts
/// here exist so tests and the debug seed helper can populate rows.
class SampleRepository {
  SampleRepository(this._db);

  final ActivityDatabase _db;

  Future<void> insertLocationSample({
    required String activityId,
    required LocationSample sample,
  }) {
    return _db.into(_db.locationSamples).insert(
          LocationSamplesCompanion.insert(
            activityId: activityId,
            sequence: sample.sequence,
            segmentIndex: sample.segmentIndex,
            timestampEpochMs: sample.timestampEpochMs,
            elapsedRealtimeNanos: sample.elapsedRealtimeNanos,
            movingElapsedMs: sample.movingElapsedMs,
            latitude: sample.latitude,
            longitude: sample.longitude,
            altitudeMeters: Value(sample.altitudeMeters),
            horizontalAccuracyMeters: Value(sample.horizontalAccuracyMeters),
            verticalAccuracyMeters: Value(sample.verticalAccuracyMeters),
            speedMps: Value(sample.speedMps),
            bearingDeg: Value(sample.bearingDeg),
            distanceDeltaMeters: sample.distanceDeltaMeters,
            cumulativeDistanceMeters: sample.cumulativeDistanceMeters,
          ),
        );
  }

  Future<void> insertLocationSamples({
    required String activityId,
    required List<LocationSample> samples,
  }) async {
    await _db.batch((batch) {
      batch.insertAll(_db.locationSamples, [
        for (final sample in samples)
          LocationSamplesCompanion.insert(
            activityId: activityId,
            sequence: sample.sequence,
            segmentIndex: sample.segmentIndex,
            timestampEpochMs: sample.timestampEpochMs,
            elapsedRealtimeNanos: sample.elapsedRealtimeNanos,
            movingElapsedMs: sample.movingElapsedMs,
            latitude: sample.latitude,
            longitude: sample.longitude,
            altitudeMeters: Value(sample.altitudeMeters),
            horizontalAccuracyMeters: Value(sample.horizontalAccuracyMeters),
            verticalAccuracyMeters: Value(sample.verticalAccuracyMeters),
            speedMps: Value(sample.speedMps),
            bearingDeg: Value(sample.bearingDeg),
            distanceDeltaMeters: sample.distanceDeltaMeters,
            cumulativeDistanceMeters: sample.cumulativeDistanceMeters,
          ),
      ]);
    });
  }

  /// Full sample rows ordered by sequence. Prefer a projection for UI loads.
  Future<List<LocationSample>> listByActivity(String activityId) async {
    final rows = await (_db.select(_db.locationSamples)
          ..where((tbl) => tbl.activityId.equals(activityId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.sequence)]))
        .get();
    return [for (final row in rows) locationSampleFromRow(row)];
  }

  Future<List<MapTrackPoint>> mapTrack(String activityId) async {
    final samples = _db.locationSamples;
    final query = _db.selectOnly(samples)
      ..addColumns([samples.segmentIndex, samples.latitude, samples.longitude])
      ..where(samples.activityId.equals(activityId))
      ..orderBy([OrderingTerm.asc(samples.sequence)]);
    final rows = await query.get();
    return [
      for (final row in rows)
        MapTrackPoint(
          segmentIndex: row.read(samples.segmentIndex)!,
          latitude: row.read(samples.latitude)!,
          longitude: row.read(samples.longitude)!,
        ),
    ];
  }

  Future<List<SplitProjection>> splitProjection(String activityId) async {
    final samples = _db.locationSamples;
    final query = _db.selectOnly(samples)
      ..addColumns([
        samples.sequence,
        samples.movingElapsedMs,
        samples.cumulativeDistanceMeters,
        samples.timestampEpochMs,
      ])
      ..where(samples.activityId.equals(activityId))
      ..orderBy([OrderingTerm.asc(samples.sequence)]);
    final rows = await query.get();
    return [
      for (final row in rows)
        SplitProjection(
          sequence: row.read(samples.sequence)!,
          movingElapsedMs: row.read(samples.movingElapsedMs)!,
          cumulativeDistanceMeters: row.read(samples.cumulativeDistanceMeters)!,
          timestampEpochMs: row.read(samples.timestampEpochMs)!,
        ),
    ];
  }

  Future<List<PaceGraphPoint>> paceGraph(String activityId) async {
    final samples = _db.locationSamples;
    final query = _db.selectOnly(samples)
      ..addColumns([
        samples.sequence,
        samples.movingElapsedMs,
        samples.cumulativeDistanceMeters,
        samples.timestampEpochMs,
        samples.speedMps,
      ])
      ..where(samples.activityId.equals(activityId))
      ..orderBy([OrderingTerm.asc(samples.sequence)]);
    final rows = await query.get();
    return [
      for (final row in rows)
        PaceGraphPoint(
          sequence: row.read(samples.sequence)!,
          movingElapsedMs: row.read(samples.movingElapsedMs)!,
          cumulativeDistanceMeters: row.read(samples.cumulativeDistanceMeters)!,
          timestampEpochMs: row.read(samples.timestampEpochMs)!,
          speedMps: row.read(samples.speedMps),
        ),
    ];
  }

  Future<List<ElevationGraphPoint>> elevationGraph(String activityId) async {
    final samples = _db.locationSamples;
    final query = _db.selectOnly(samples)
      ..addColumns([
        samples.sequence,
        samples.movingElapsedMs,
        samples.cumulativeDistanceMeters,
        samples.altitudeMeters,
      ])
      ..where(
        samples.activityId.equals(activityId) & samples.altitudeMeters.isNotNull(),
      )
      ..orderBy([OrderingTerm.asc(samples.sequence)]);
    final rows = await query.get();
    return [
      for (final row in rows)
        ElevationGraphPoint(
          sequence: row.read(samples.sequence)!,
          movingElapsedMs: row.read(samples.movingElapsedMs)!,
          cumulativeDistanceMeters: row.read(samples.cumulativeDistanceMeters)!,
          altitudeMeters: row.read(samples.altitudeMeters)!,
        ),
    ];
  }
}
