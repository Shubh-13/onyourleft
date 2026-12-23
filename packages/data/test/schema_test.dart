import 'dart:io';

import 'package:data/data.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('schema create makes the design tables and indexes', () async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);

    final tables = await db.customSelect(
      "SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name",
    ).get();
    final tableNames = tables.map((row) => row.read<String>('name')).toSet();
    expect(
      tableNames,
      containsAll([
        'activities',
        'location_samples',
        'heart_rate_samples',
        'pause_intervals',
      ]),
    );

    final indexes = await db.customSelect(
      "SELECT name, sql FROM sqlite_master WHERE type = 'index'",
    ).get();
    final indexSql = {
      for (final row in indexes)
        row.read<String>('name'): row.read<String?>('sql') ?? '',
    };

    expect(indexSql.keys, contains('idx_activities_status_started'));
    expect(indexSql.keys, contains('idx_activities_one_active_session'));
    expect(indexSql.keys, contains('idx_heart_rate_activity_timestamp'));
    expect(indexSql.keys, contains('idx_pause_activity_paused_at'));

    final sampleTable = await db.customSelect(
      "SELECT sql FROM sqlite_master WHERE type = 'table' AND name = 'location_samples'",
    ).getSingle();
    final sampleSql = sampleTable.read<String>('sql').toLowerCase();
    expect(sampleSql, contains('unique'));
    expect(sampleSql, contains('activityid'));
    expect(sampleSql, contains('sequence'));
    expect(sampleSql, contains('on delete cascade'));
    expect(
      indexSql.values.where(
        (sql) =>
            sql.toLowerCase().contains('location_samples') &&
            sql.toLowerCase().contains('timestampepochms'),
      ),
      isEmpty,
    );

    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.data.values.single, activitySchemaVersion);
  });

  test('file connections enable WAL, foreign keys, and busy timeout', () async {
    final dir = await Directory.systemTemp.createTemp('oyl-db-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File(p.join(dir.path, activityDatabaseFileName));
    final db = ActivityDatabase(
      NativeDatabase(file, setup: configureActivityConnection),
    );
    addTearDown(db.close);

    final journal = await db.customSelect('PRAGMA journal_mode').getSingle();
    final foreignKeys = await db.customSelect('PRAGMA foreign_keys').getSingle();
    final busyTimeout = await db.customSelect('PRAGMA busy_timeout').getSingle();

    expect(journal.data.values.single.toString().toLowerCase(), 'wal');
    expect(foreignKeys.data.values.single, 1);
    expect(busyTimeout.data.values.single, activityBusyTimeoutMs);
  });
}
