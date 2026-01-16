import 'package:flutter/material.dart';

class GradientBorderCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double borderWidth;
  final EdgeInsets padding;

  const GradientBorderCard({
    super.key,
    required this.child,
    this.borderRadius = 28,
    this.borderWidth = 2,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final gradient = isDark
        ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE8FF3F),
              Color(0xFFFFF3A0),
            ],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF1E6C9), // warm cream
              Color(0xFFE6D8B5),
            ],
          );

    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: isDark
            ? null
            : [
                // 🌤️ soft ambient lift (light mode only)
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      padding: EdgeInsets.all(isDark ? borderWidth : borderWidth * 0.7),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(borderRadius - borderWidth),
          boxShadow: isDark
              ? [
                  // 🌙 inner glow (dark only)
                  BoxShadow(
                    color: const Color(0xFFE8FF3F).withOpacity(0.12),
                    blurRadius: 24,
                    spreadRadius: -12,
                  ),
                ]
              : [
                  // ✨ inner highlight wash (light only)
                  BoxShadow(
                    color: Colors.white.withOpacity(0.6),
                    blurRadius: 12,
                    spreadRadius: -8,
                    offset: const Offset(0, -4),
                  ),
                ],
        ),
        child: child,
      ),
    );
  }
}
