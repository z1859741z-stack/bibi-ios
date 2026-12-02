import 'package:material_ui/material_ui.dart';

/// 哔哔: a cheap "liquid glass" look for small surfaces (pills, chips).
///
/// It is only a decoration painted *behind* the child (soft white gradient,
/// bright hairline edge and a faint tinted shadow), so text and icons on top
/// stay crisp. No blur layer is ever composited over text.
BoxDecoration glassDecoration(
  ColorScheme colorScheme, {
  BorderRadius borderRadius = const BorderRadius.all(Radius.circular(25)),
}) {
  final isDark = colorScheme.brightness == Brightness.dark;
  return BoxDecoration(
    borderRadius: borderRadius,
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDark
          ? [
              Colors.white.withValues(alpha: 0.12),
              Colors.white.withValues(alpha: 0.05),
            ]
          : [
              Colors.white.withValues(alpha: 0.92),
              colorScheme.primaryContainer.withValues(alpha: 0.32),
            ],
    ),
    border: Border.all(
      color: isDark
          ? Colors.white.withValues(alpha: 0.16)
          : Colors.white.withValues(alpha: 0.95),
      width: 0.8,
    ),
    boxShadow: [
      BoxShadow(
        color: isDark
            ? Colors.black.withValues(alpha: 0.28)
            : colorScheme.primary.withValues(alpha: 0.10),
        blurRadius: 14,
        offset: const Offset(0, 4),
      ),
    ],
  );
}
