import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF228C5B); // Green
  static const Color primaryDark = Color(0xFF16603D);
  static const Color primaryLight = Color(0xFFE8F5EE);
  
  static const Color secondary = Color(0xFFFCD761); // Gold / Yellow
  static const Color secondaryDark = Color(0xFFD4AC20);
  static const Color secondaryLight = Color(0xFFFFF9E5);

  // Accent & Status Colors
  static const Color openGreen = Color(0xFF10B981);
  static const Color closedRed = Color(0xFFEF4444);
  static const Color warningOrange = Color(0xFFF59E0B);
  static const Color infoBlue = Color(0xFF3B82F6);

  // Neutral Palette
  static const Color background = Color(0xFFF8FAF9);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  // Dark Mode Support
  static const Color darkBackground = Color(0xFF121D18);
  static const Color darkSurface = Color(0xFF1A2822);
  static const Color darkTextPrimary = Color(0xFFF8FAF9);
  static const Color darkTextSecondary = Color(0xFF94A3B8);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF2CB173)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, Color(0xFFFFE58F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroOverlayGradient = LinearGradient(
    colors: [Colors.black87, Colors.transparent],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );
}
