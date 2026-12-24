import 'package:flutter/foundation.dart';

import 'map_support_stub.dart' if (dart.library.io) 'map_support_io.dart';

/// MapLibre runs on Android. Widget tests and desktop use the fallback map.
bool get nativeMapSupported {
  if (kIsWeb) {
    return false;
  }
  return isAndroidPlatform;
}

const openFreeMapDarkStyle = 'https://tiles.openfreemap.org/styles/dark';
const openFreeMapLightStyle = 'https://tiles.openfreemap.org/styles/liberty';
const osmAttribution = '© OpenStreetMap contributors · OpenFreeMap';
