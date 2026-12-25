import 'package:flutter/material.dart';

abstract final class Space {
  static const s = 8.0, m = 16.0, l = 24.0;
}

ThemeData liflowTheme(Brightness b) {
  final dark = b == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF1F8A70),
    brightness: b,
  ).copyWith(
    surface: dark ? const Color(0xFF070B16) : const Color(0xFFF5F7FA),
    onSurface: dark ? const Color(0xFFD5DBE6) : const Color(0xFF111A2E),
    surfaceContainer: dark ? const Color(0xFF101A30) : Colors.white,
  );
  return ThemeData(colorScheme: scheme, scaffoldBackgroundColor: scheme.surface);
}
