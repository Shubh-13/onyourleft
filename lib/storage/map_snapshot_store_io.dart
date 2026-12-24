import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// App-private PNG snapshots of a saved route on map tiles.
class MapSnapshotStore {
  Future<Directory> _directory() async {
    final support = await getApplicationSupportDirectory();
    final dir = Directory(p.join(support.path, 'map_snapshots'));
    await dir.create(recursive: true);
    return dir;
  }

  Future<File> fileFor(String activityId) async {
    final dir = await _directory();
    return File(p.join(dir.path, '$activityId.png'));
  }

  Future<String?> save(String activityId, Uint8List bytes) async {
    final file = await fileFor(activityId);
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Future<void> delete(String activityId) async {
    final file = await fileFor(activityId);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
