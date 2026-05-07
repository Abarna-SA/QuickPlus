import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppSnackBar {
  static void showSuccess(BuildContext context, String message) {
    HapticFeedback.lightImpact();
    final theme = Theme.of(context);
    _showSnackBar(context, message, theme.colorScheme.primary, Icons.check_circle_rounded, theme);
  }

  static void showError(BuildContext context, String message) {
    HapticFeedback.mediumImpact();
    final theme = Theme.of(context);
    _showSnackBar(context, message, theme.colorScheme.error, Icons.error_rounded, theme);
  }

  static void showInfo(BuildContext context, String message) {
    HapticFeedback.selectionClick();
    final theme = Theme.of(context);
    _showSnackBar(context, message, theme.colorScheme.tertiary, Icons.info_rounded, theme);
  }

  static void _showSnackBar(
    BuildContext context, 
    String message, 
    Color color, 
    IconData icon,
    ThemeData theme,
  ) {
    final isDark = theme.brightness == Brightness.dark;

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          behavior: SnackBarBehavior.fixed, // Avoids 'Floating SnackBar presented off screen' crash
          padding: EdgeInsets.zero,
          content: Padding(
            padding: const EdgeInsets.only(bottom: 24, left: 16, right: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface.withValues(alpha: isDark ? 0.7 : 0.9),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: color.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.1),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, color: color, size: 24),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          message,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          duration: const Duration(seconds: 4),
        ),
      );
  }
}
