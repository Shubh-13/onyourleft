import 'package:drift/drift.dart';

import 'activity_database.dart';
import 'memory_executor_web.dart';

/// Chrome review target: keep the same Drift schema in an in-memory wasm DB.
///
/// Android remains the product store. This path exists so the Flutter UI can
/// run in a browser when no phone or emulator is attached.
ActivityDatabase openActivityDatabase({Object? file}) {
  return ActivityDatabase(
    LazyDatabase(() async {
      await loadWebSqlite();
      return openMemoryExecutor();
    }),
  );
}
