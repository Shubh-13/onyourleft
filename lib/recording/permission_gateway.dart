import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

import '../ui/map/map_support_stub.dart'
    if (dart.library.io) '../ui/map/map_support_io.dart';

enum LocationReadiness { ready, needsPermission, coarseOnly, unavailable }

class PermissionSnapshot {
  const PermissionSnapshot({
    required this.location,
    required this.notificationsGranted,
  });

  final LocationReadiness location;
  final bool notificationsGranted;

  bool get canRecord => location == LocationReadiness.ready;

  /// Coarse or fine is enough to start a location foreground service.
  bool get hasLocationGrant =>
      location == LocationReadiness.ready ||
      location == LocationReadiness.coarseOnly;
}

abstract class PermissionGateway {
  Future<PermissionSnapshot> current();
  Future<PermissionSnapshot> requestForRecording();
}

class DevicePermissionGateway implements PermissionGateway {
  DevicePermissionGateway({required this.hasFineLocation});

  final Future<bool> Function() hasFineLocation;

  @override
  Future<PermissionSnapshot> current() async {
    return PermissionSnapshot(
      location: await _locationReadiness(),
      notificationsGranted: await _notificationsGranted(),
    );
  }

  @override
  Future<PermissionSnapshot> requestForRecording() async {
    if (!_isAndroid) {
      return current();
    }
    await [
      Permission.locationWhenInUse,
      if (await _needsNotificationRequest()) Permission.notification,
    ].request();
    return current();
  }

  Future<LocationReadiness> _locationReadiness() async {
    if (!_isAndroid) {
      return LocationReadiness.unavailable;
    }
    if (await hasFineLocation()) {
      return LocationReadiness.ready;
    }
    final coarse = await Permission.locationWhenInUse.status;
    if (coarse.isGranted) {
      return LocationReadiness.coarseOnly;
    }
    return LocationReadiness.needsPermission;
  }

  Future<bool> _notificationsGranted() async {
    if (!_isAndroid) {
      return true;
    }
    if (!await _needsNotificationRequest()) {
      return true;
    }
    return Permission.notification.isGranted;
  }

  Future<bool> _needsNotificationRequest() async {
    return _isAndroid;
  }

  bool get _isAndroid => !kIsWeb && isAndroidPlatform;
}

class GrantedPermissionGateway implements PermissionGateway {
  const GrantedPermissionGateway();

  @override
  Future<PermissionSnapshot> current() async {
    return const PermissionSnapshot(
      location: LocationReadiness.ready,
      notificationsGranted: true,
    );
  }

  @override
  Future<PermissionSnapshot> requestForRecording() => current();
}
