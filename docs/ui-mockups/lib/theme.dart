import 'package:flutter/material.dart';

class AccentOption {
  const AccentOption({required this.id, required this.label, required this.color});

  final String id;
  final String label;
  final Color color;
}

const accentOptions = <AccentOption>[
  AccentOption(id: 'mint', label: 'Mint', color: Color(0xFF3DDC97)),
  AccentOption(id: 'yellow', label: 'Yellow', color: Color(0xFFFFE14A)),
  AccentOption(id: 'sky', label: 'Sky', color: Color(0xFF4DA3FF)),
  AccentOption(id: 'teal', label: 'Teal', color: Color(0xFF2EC4B6)),
  AccentOption(id: 'ice', label: 'Ice', color: Color(0xFF7DD3FC)),
];

ThemeData buildDarkAccentTheme(Color accent) {
  const background = Color(0xFF0B0B0D);
  const surface = Color(0xFF16161A);
  final scheme = ColorScheme.dark(
    primary: accent,
    onPrimary: const Color(0xFF0B0B0D),
    secondary: accent,
    onSecondary: const Color(0xFF0B0B0D),
    surface: background,
    onSurface: Colors.white,
    onSurfaceVariant: const Color(0xFF9A9AA3),
    surfaceContainerHighest: surface,
    outlineVariant: const Color(0xFF2A2A30),
  );

  final base = ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: Colors.white,
      displayColor: Colors.white,
    ).copyWith(
      headlineLarge: base.textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.8,
        color: Colors.white,
      ),
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: Colors.white,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: base.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      foregroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: surface,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      clipBehavior: Clip.antiAlias,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: const Color(0xFF0B0B0D),
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: surface,
      selectedColor: accent,
      labelStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      secondaryLabelStyle: const TextStyle(color: Color(0xFF0B0B0D), fontWeight: FontWeight.w700),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: BorderSide.none,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: const Color(0xFF101014),
      indicatorColor: accent,
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    ),
  );
}

Route<T> fadeSlideRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    pageBuilder: (_, __, ___) => page,
    transitionDuration: const Duration(milliseconds: 260),
    transitionsBuilder: (_, animation, __, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0.03, 0.02), end: Offset.zero).animate(curved),
          child: child,
        ),
      );
    },
  );
}
