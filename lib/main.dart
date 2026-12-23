import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'bootstrap/app_bootstrap.dart';
import 'state/providers.dart';

Future<void> main() async {
  final services = await bootstrapApp();
  runApp(
    ProviderScope(
      overrides: [
        appServicesProvider.overrideWithValue(services),
      ],
      child: const OnYourLeftApp(),
    ),
  );
}
