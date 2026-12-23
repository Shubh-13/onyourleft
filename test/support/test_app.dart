import 'package:data/data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:onyourleft/app.dart';
import 'package:onyourleft/bootstrap/app_bootstrap.dart';
import 'package:onyourleft/recording/wakelock_gateway.dart';
import 'package:onyourleft/state/providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

Future<Widget> buildTestApp({
  required ActivityDatabase database,
  FakeRecordingGateway? recording,
  FakePermissionGateway? permissions,
}) async {
  SharedPreferences.setMockInitialValues({});
  final services = AppServices(
    database: database,
    preferences: await ActivityPreferences.open(),
    recording: recording ?? FakeRecordingGateway(),
    permissions: permissions ?? FakePermissionGateway(),
    wakelock: NoopWakelockGateway(),
  );
  return ProviderScope(
    overrides: [
      appServicesProvider.overrideWithValue(services),
    ],
    child: const OnYourLeftApp(),
  );
}
