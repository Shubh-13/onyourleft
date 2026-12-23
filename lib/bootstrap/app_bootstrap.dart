import 'package:data/data.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../recording/permission_gateway.dart';
import '../recording/recording_gateway.dart';
import '../recording/wakelock_gateway.dart';
import 'debug_seed_launch.dart';

class AppServices {
  const AppServices({
    required this.database,
    required this.preferences,
    required this.recording,
    required this.permissions,
    required this.wakelock,
  });

  final ActivityDatabase database;
  final ActivityPreferences preferences;
  final RecordingGateway recording;
  final PermissionGateway permissions;
  final WakelockGateway wakelock;
}

/// Opens Drift so `activity.db` exists with schema version 1 before recover/start.
Future<AppServices> bootstrapApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = openActivityDatabase();
  await ActivityRepository(database).listCompletedRecents(limit: 1);
  await seedReviewActivitiesIfNeeded(database);
  final recording = kIsWeb
      ? const UnavailableRecordingGateway()
      : PluginRecordingGateway();
  return AppServices(
    database: database,
    preferences: await ActivityPreferences.open(),
    recording: recording,
    permissions: DevicePermissionGateway(
      hasFineLocation: recording.hasFineLocationPermission,
    ),
    wakelock: kIsWeb ? NoopWakelockGateway() : PluginWakelockGateway(),
  );
}
