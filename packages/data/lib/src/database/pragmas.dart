import 'package:sqlite3/sqlite3.dart';

import 'schema.dart';

/// Applies the connection pragmas required on every Drift and Android open.
void configureActivityConnection(Database database) {
  database.execute('PRAGMA journal_mode = WAL;');
  database.execute('PRAGMA foreign_keys = ON;');
  database.execute('PRAGMA busy_timeout = $activityBusyTimeoutMs;');
}
