import 'dart:io';

import 'package:material_ui/material_ui.dart';

Widget snapshotImage(String path) {
  return Image.file(
    File(path),
    fit: BoxFit.cover,
    width: double.infinity,
  );
}
