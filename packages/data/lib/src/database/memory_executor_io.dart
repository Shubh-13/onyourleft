import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import 'pragmas.dart';

QueryExecutor openMemoryExecutor() {
  return NativeDatabase.memory(setup: configureActivityConnection);
}
