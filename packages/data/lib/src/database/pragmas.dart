import 'package:sqlite3/common.dart';

import 'schema.dart';

/// Applies the connection pragmas required on every Drift and Android open.
void configureActivityConnection(CommonDatabase database) {
  database.execute('PRAGMA journal_mode = WAL;');
  database.execute('PRAGMA foreign_keys = ON;');
  database.execute('PRAGMA busy_timeout = $activityBusyTimeoutMs;');
}
