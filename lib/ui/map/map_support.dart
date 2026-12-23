import 'dart:io';

import 'package:flutter/foundation.dart';

/// MapLibre runs on Android. Widget tests and desktop use the fallback map.
bool get nativeMapSupported {
  if (kIsWeb) {
    return false;
  }
  return Platform.isAndroid;
}

const openFreeMapDarkStyle = 'https://tiles.openfreemap.org/styles/dark';
const openFreeMapLightStyle = 'https://tiles.openfreemap.org/styles/liberty';
const osmAttribution = '© OpenStreetMap contributors · OpenFreeMap';
