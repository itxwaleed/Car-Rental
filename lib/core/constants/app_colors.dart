import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand
  static const Color primary       = Color(0xFF007BFF); // Vivid blue from logo
  static const Color secondary     = Color(0xFF0056B3); // Darker blue
  static const Color accent        = Color(0xFF007BFF); // Vivid blue accent
  static const Color accentLight   = Color(0x1A007BFF); // Blue 10% opacity

  // Backgrounds
  static const Color background    = Color(0xFFF5F6FA); // Off-white
  static const Color surface       = Color(0xFFFFFFFF); // Pure white card
  static const Color surfaceDark   = Color(0xFF004085); // Dark card on blue bg

  // Borders
  static const Color border        = Color(0xFFEAECEF); // Light gray border

  // Text
  static const Color textPrimary   = Color(0xFF1A1D2E);
  static const Color textSecondary = Color(0xFF8A90A2);
  static const Color textLight     = Color(0xFFFFFFFF);
  static const Color textMuted     = Color(0x99FFFFFF); // white 60%

  // Semantic
  static const Color success       = Color(0xFF2ECC71);
  static const Color error         = Color(0xFFE74C3C);
  static const Color info          = Color(0xFF4A90D9);

  // Gradients
  static const LinearGradient heroBg = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF007BFF), Color(0xFF0056B3)],
  );
  static const LinearGradient splashBg = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF007BFF), Color(0xFF0056B3)],
  );
}
