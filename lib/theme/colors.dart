// lib/theme/colors.dart
import 'package:flutter/material.dart';

class FundyColors {
  static const Color primary = Color(0xFF2A9D8F);
  static const Color secondary = Color(0xFF27AE60);
  static const Color accent = Color(0xFF2ECC71);
  static const Color error = Color(0xFFE74C3C);
  static const Color warning = Color(0xFFF39C12);
  static const Color success = Color(0xFF27AE60);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  static LinearGradient get successGradient => const LinearGradient(
        colors: [secondary, Color(0xFF2ECC71)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get errorGradient => const LinearGradient(
        colors: [error, Color(0xFFE74C3C)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}

class FundyLightTheme {
  // Surface colors
  static const Color background = Color(0xFFF8F9FA); // Light gray background
  static const Color surface = Color(0xFFFFFFFF); // Cards, dialogs
  static const Color surfaceVariant =
      Color(0xFFE9ECEF); // Subtle differentiation

  // Text colors
  static const Color onBackground = Color(0xFF1A1C1E); // Primary text
  static const Color onSurface = Color(0xFF2C3E50); // Secondary text
  static const Color onSurfaceVariant = Color(0xFF7B8A8B); // Tertiary text

  // Interactive colors
  static const Color primaryContainer =
      Color(0xFFA7E4D9); // Light teal for filled buttons
  static const Color onPrimaryContainer =
      Color(0xFF00201B); // Text on primary container

  // Border and divider
  static const Color outline = Color(0xFFBDC3C7); // Borders
  static const Color outlineVariant = Color(0xFFECF0F1); // Subtle borders

  // Semantic colors for light theme
  static const Color shadow = Color(0x1A000000); // Shadow color
  static const Color scrim = Color(0x33000000); // Overlay scrim

  // Special widgets
  static const Color progressBackground =
      Color(0xFFE8F6F3); // Progress bar background
  static const Color cardHighlight = Color(0xFFF6FFFD); // Card highlight
}

class FundyDarkTheme {
  // Surface colors
  static const Color background = Color(0xFF121212); // Dark background
  static const Color surface = Color(0xFF1E1E1E); // Cards, dialogs
  static const Color surfaceVariant =
      Color(0xFF2D2D2D); // Subtle differentiation

  // Text colors
  static const Color onBackground = Color(0xFFE1E3E5); // Primary text
  static const Color onSurface = Color(0xFFC8C9CC); // Secondary text
  static const Color onSurfaceVariant = Color(0xFF9E9E9E); // Tertiary text

  // Interactive colors
  static const Color primaryContainer =
      Color(0xFF005C53); // Dark teal for filled buttons
  static const Color onPrimaryContainer =
      Color(0xFFA7E4D9); // Text on primary container

  // Border and divider
  static const Color outline = Color(0xFF404040); // Borders
  static const Color outlineVariant = Color(0xFF333333); // Subtle borders

  // Semantic colors for dark theme
  static const Color shadow = Color(0x00000000); // Minimal shadow in dark
  static const Color scrim = Color(0x66000000); // Overlay scrim

  // Special widgets
  static const Color progressBackground =
      Color(0xFF2A3B3A); // Progress bar background
  static const Color cardHighlight = Color(0xFF253331); // Card highlight
}
