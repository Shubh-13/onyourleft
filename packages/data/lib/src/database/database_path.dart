import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'schema.dart';

/// Resolves the on-device `activity.db` file.
///
/// On Android the path is the app-private databases directory, equivalent to
/// `Context.getDatabasePath("activity.db")`:
/// `<dataDir>/databases/activity.db`. The file is never placed on external
/// storage.
Future<File> activityDatabaseFile() async {
  if (Platform.isAndroid) {
    final filesDir = await getApplicationSupportDirectory();
    final databasesDir = Directory(p.join(filesDir.parent.path, 'databases'));
    await databasesDir.create(recursive: true);
    return File(p.join(databasesDir.path, activityDatabaseFileName));
  }

  final supportDir = await getApplicationSupportDirectory();
  await supportDir.create(recursive: true);
  return File(p.join(supportDir.path, activityDatabaseFileName));
}
