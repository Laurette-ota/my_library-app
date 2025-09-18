import 'package:flutter/material.dart';

/// Palette et nuances globales de l’app.
class AppColors {
  // Thème
  static const primary   = Color(0xFF4A90E2);
  static const secondary = Color(0xFF50E3C2);
  static const accent    = Color(0xFFB8E986);


  // Glassmorphism
  static Color glassFill   = Colors.white.withOpacity(0.15);
  static Color glassBorder = Colors.white.withOpacity(0.25);

  // Fonds
  static const darkBg  = Color(0xFF121212);
  static const lightBg = Color(0xFFF5F5F5);

  // Statuts
  static const read    = Color(0xFF4CAF50);
  static const reading = Color(0xFFFF9800);
  static const toRead  = Color(0xFF2196F3);

  static const onboardingGradient = [
    Color(0xFFD7E9F7),
    Color(0xFFB4D4F4),
    Color(0xFF9FC5F8),
  ];

  // Splash gradient
  static const splashGradient = [
    Color(0xFF4A90E2),
    Color(0xFF50E3C2),
    Color(0xFFB8E986),
  ];

  //Text
  static const textPrimary  = Colors.black87;
  static const textSecondary  = Colors.black54;
}
