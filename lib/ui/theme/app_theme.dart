import 'package:material_ui/material_ui.dart';

import 'accent.dart';

ThemeData buildDarkAccentTheme(Color accent) {
  final scheme = ColorScheme.dark(
    primary: accent,
    onPrimary: darkBackground,
    secondary: accent,
    onSecondary: darkBackground,
    surface: darkBackground,
    onSurface: Colors.white,
    onSurfaceVariant: const Color(0xFF9A9AA3),
    surfaceContainerHighest: darkCard,
    outlineVariant: const Color(0xFF2A2A30),
  );
  return _baseTheme(scheme, accent, darkBackground, darkCard, Colors.white);
}

ThemeData buildLightAccentTheme(Color accent) {
  const background = Color(0xFFF4F5F7);
  const card = Color(0xFFFFFFFF);
  final scheme = ColorScheme.light(
    primary: accent,
    onPrimary: darkBackground,
    secondary: accent,
    onSecondary: darkBackground,
    surface: background,
    onSurface: const Color(0xFF121216),
    onSurfaceVariant: const Color(0xFF5C5C66),
    surfaceContainerHighest: card,
    outlineVariant: const Color(0xFFD8D8DE),
  );
  return _baseTheme(scheme, accent, background, card, const Color(0xFF121216));
}

ThemeData _baseTheme(
  ColorScheme scheme,
  Color accent,
  Color background,
  Color card,
  Color foreground,
) {
  final base = ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    brightness: scheme.brightness,
    scaffoldBackgroundColor: background,
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: foreground,
      displayColor: foreground,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      foregroundColor: foreground,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: card,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      clipBehavior: Clip.antiAlias,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: darkBackground,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.brightness == Brightness.dark
          ? const Color(0xFF101014)
          : card,
      indicatorColor: accent,
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
