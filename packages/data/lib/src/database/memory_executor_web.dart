import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:sqlite3/wasm.dart';

import 'pragmas.dart';

WasmSqlite3? _sqlite3;

Future<WasmSqlite3> loadWebSqlite() async {
  final existing = _sqlite3;
  if (existing != null) {
    return existing;
  }
  final sqlite3 = await WasmSqlite3.loadFromUrl(Uri.parse('/sqlite3.wasm'));
  sqlite3.registerVirtualFileSystem(InMemoryFileSystem(), makeDefault: true);
  _sqlite3 = sqlite3;
  return sqlite3;
}

QueryExecutor openMemoryExecutor() {
  final sqlite3 = _sqlite3;
  if (sqlite3 == null) {
    throw StateError('Web SQLite is not loaded');
  }
  return WasmDatabase.inMemory(
    sqlite3,
    setup: configureActivityConnection,
  );
}
