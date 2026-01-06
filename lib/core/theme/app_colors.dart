import 'package:flutter/material.dart';

/// Centralized color palette for the application.
/// All colors are defined as constants for consistency and easy theming.
abstract final class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF4CAF50);
  static const Color primaryLight = Color(0xFFE8F5E9);

  // Background colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Colors.white;

  // Text colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textMuted = Color(0xFF9E9E9E);

  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // Metric specific colors
  static const Color heartRateImproved = Color(0xFF4CAF50);
  static const Color stressedStatus = Color(0xFFFF9800);

  // Organ colors
  static const Color organActive = Color(0xFF4A90D9);
  static const Color organInactive = Color(0xFFBDBDBD);

  // Selection indicator
  static const Color selectionBorder = Color(0xFFFFB74D);

  // Body silhouette
  static const Color bodySilhouette = Color(0xFFE0E0E0);
}

