import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'routing/app_router.dart';
import 'state/providers.dart';
import 'ui/theme/app_theme.dart';

class OnYourLeftApp extends ConsumerStatefulWidget {
  const OnYourLeftApp({super.key, this.router});

  final GoRouter? router;

  @override
  ConsumerState<OnYourLeftApp> createState() => _OnYourLeftAppState();
}

class _OnYourLeftAppState extends ConsumerState<OnYourLeftApp> {
  late final GoRouter _router = widget.router ?? createAppRouter();

  @override
  Widget build(BuildContext context) {
    final accent = ref.watch(accentColorProvider);
    return MaterialApp.router(
      title: 'onyourleft',
      debugShowCheckedModeBanner: false,
      theme: buildLightAccentTheme(accent),
      darkTheme: buildDarkAccentTheme(accent),
      themeMode: ThemeMode.system,
      routerConfig: _router,
    );
  }
}
