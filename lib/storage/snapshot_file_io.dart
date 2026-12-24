import 'dart:io';

bool snapshotFileExists(String path) {
  final file = File(path);
  // Blank MapLibre captures are tiny; keep those off the detail screen.
  return file.existsSync() && file.lengthSync() > 40000;
}
