// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ThemeModeType {
  light('Light'),
  dark('Dark'),
  system('System');

  final String displayName;
  const ThemeModeType(this.displayName);
}

class ThemeNotifier extends StateNotifier<ThemeModeType> {
  ThemeNotifier() : super(ThemeModeType.system);

  void setTheme(ThemeModeType theme) {
    state = theme;
  }

  ThemeMode get materialThemeMode {
    switch (state) {
      case ThemeModeType.light:
        return ThemeMode.light;
      case ThemeModeType.dark:
        return ThemeMode.dark;
      case ThemeModeType.system:
        return ThemeMode.system;
    }
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeModeType>(
  (ref) => ThemeNotifier(),
);

final materialThemeModeProvider = Provider<ThemeMode>((ref) {
  final themeModeType = ref.watch(themeProvider);
  switch (themeModeType) {
    case ThemeModeType.light:
      return ThemeMode.light;
    case ThemeModeType.dark:
      return ThemeMode.dark;
    case ThemeModeType.system:
      return ThemeMode.system;
  }
});
