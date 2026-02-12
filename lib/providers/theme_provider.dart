// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ThemeModeType {
  light('Light'),
  dark('Dark'),
  system('System');

  final String displayName;
  const ThemeModeType(this.displayName);
}

class ThemeNotifier extends StateNotifier<ThemeModeType> {
  ThemeNotifier() : super(ThemeModeType.system) {
    // Load saved theme when initializing
    _loadSavedTheme();
  }

  // Key for SharedPreferences
  static const String _themeKey = 'selected_theme';

  Future<void> _loadSavedTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedTheme = prefs.getString(_themeKey);

      if (savedTheme != null) {
        // Find the matching enum value
        final theme = ThemeModeType.values.firstWhere(
          (e) => e.toString() == savedTheme,
          orElse: () => ThemeModeType.system,
        );
        state = theme;
      }
    } catch (e) {
      // If there's an error, keep the default theme
      print('Error loading saved theme: $e');
    }
  }

  Future<void> setTheme(ThemeModeType theme) async {
    state = theme;

    // Save to SharedPreferences
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, theme.toString());
    } catch (e) {
      print('Error saving theme: $e');
    }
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

// Optional: Provider to check if theme is loading
final themeLoadingProvider = Provider<bool>((ref) {
  // Initially true until theme is loaded
  // You can add loading logic if needed
  return false;
});
