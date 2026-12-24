import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import 'activity_database.dart';
import 'database_path.dart';
import 'pragmas.dart';

/// Opens `activity.db` with WAL, foreign keys, and busy timeout.
///
/// Uses Drift's bundled SQLite from `package:sqlite3`, not platform
/// `android.database.sqlite`.
ActivityDatabase openActivityDatabase({File? file}) {
  return ActivityDatabase(
    LazyDatabase(() async {
      if (Platform.isAndroid) {
        sqlite3.tempDirectory = (await getTemporaryDirectory()).path;
      }
      final dbFile = file ?? await activityDatabaseFile();
      await dbFile.parent.create(recursive: true);
      return NativeDatabase.createInBackground(
        dbFile,
        setup: configureActivityConnection,
      );
    }),
  );
}
