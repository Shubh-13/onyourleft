import 'package:drift/drift.dart';

import 'activities.dart';

/// Accepted GPS samples. Ordered loads use unique (`activityId`, `sequence`).
@DataClassName('LocationSampleRow')
class LocationSamples extends Table {
  @override
  String get tableName => 'location_samples';

  IntColumn get id => integer().autoIncrement()();

  TextColumn get activityId =>
      text().references(Activities, #id, onDelete: KeyAction.cascade)();

  IntColumn get sequence => integer()();

  IntColumn get segmentIndex => integer()();

  IntColumn get timestampEpochMs => integer()();

  IntColumn get elapsedRealtimeNanos => integer()();

  IntColumn get movingElapsedMs => integer()();

  RealColumn get latitude => real()();

  RealColumn get longitude => real()();

  RealColumn get altitudeMeters => real().nullable()();

  RealColumn get horizontalAccuracyMeters => real().nullable()();

  RealColumn get verticalAccuracyMeters => real().nullable()();

  RealColumn get speedMps => real().nullable()();

  RealColumn get bearingDeg => real().nullable()();

  RealColumn get distanceDeltaMeters => real()();

  RealColumn get cumulativeDistanceMeters => real()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {activityId, sequence},
      ];
}
