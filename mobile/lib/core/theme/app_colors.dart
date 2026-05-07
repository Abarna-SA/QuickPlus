import 'package:flutter/material.dart';

/// Quick+ PhishGuard — Design Token Color System
class AppColors {
  AppColors._();

  // ── Brand ──
  static const primary = Color(0xFF3B82F6);       // Accent Blue
  static const primaryDark = Color(0xFF3B82F6);   // Accent Blue
  static const secondary = Color(0xFF7C3AED);      // Violet
  static const secondaryDark = Color(0xFFA78BFA);  // Light Violet

  // ── Semantic ──
  static const safe = Color(0xFF10B981);          // Emerald
  static const safeDark = Color(0xFF34D399);
  static const suspicious = Color(0xFFF59E0B);    // Amber
  static const suspiciousDark = Color(0xFFFBBF24);
  static const phishing = Color(0xFFEF4444);      // Red
  static const phishingDark = Color(0xFFF87171);
  static const error = Color(0xFFDC2626);
  static const errorDark = Color(0xFFF87171);

  // ── Surfaces — Light ──
  static const backgroundLight = Color(0xFFF8F9FA);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const surfaceContainerLight = Color(0xFFE5E7EB); // Outline / Border

  // ── Surfaces — Dark ──
  static const backgroundDark = Color(0xFF0A0A0F);
  static const surfaceDark = Color(0xFF12121A);
  static const surfaceContainerDark = Color(0xFF2A2A3A);  // Outline / Border

  // ── Text ──
  static const textPrimary = Color(0xFF1A1A2E);
  static const textSecondary = Color(0xFF6B7280);
  static const textPrimaryDark = Color(0xFFFFFFFF);
  static const textSecondaryDark = Color(0xFF9CA3AF);

  // ── Verdict Colors ──
  static Color verdictColor(String verdict, {bool isDark = false}) {
    switch (verdict.toUpperCase()) {
      case 'SAFE':
        return isDark ? safeDark : safe;
      case 'SUSPICIOUS':
        return isDark ? suspiciousDark : suspicious;
      case 'PHISHING':
        return isDark ? phishingDark : phishing;
      default:
        return isDark ? textPrimaryDark : textPrimary;
    }
  }

  // ── Verdict Background (for cards) ──
  static Color verdictBackground(String verdict, {bool isDark = false}) {
    switch (verdict.toUpperCase()) {
      case 'SAFE':
        return isDark ? safe.withValues(alpha: 0.15) : safe.withValues(alpha: 0.1);
      case 'SUSPICIOUS':
        return isDark ? suspicious.withValues(alpha: 0.15) : suspicious.withValues(alpha: 0.1);
      case 'PHISHING':
        return isDark ? phishing.withValues(alpha: 0.15) : phishing.withValues(alpha: 0.1);
      default:
        return isDark ? surfaceDark : surfaceLight;
    }
  }
}
