import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Brand Colors
  static const Color primaryPurple = Color(0xFF3D0066);
  static const Color primaryPurpleLight = Color(0xFF5C0099);
  static const Color primaryPurpleDark = Color(0xFF280044);

  // Secondary - Amber/Gold
  static const Color amber = Color(0xFFFFBB00);
  static const Color amberLight = Color(0xFFFFD140);
  static const Color amberDark = Color(0xFFCC9500);

  // Background Colors
  static const Color backgroundDark = Color(0xFF1A0030);
  static const Color backgroundMedium = Color(0xFF280044);
  static const Color backgroundCard = Color(0xFF3D0066);
  static const Color backgroundSurface = Color(0xFF4A007A);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFCCBBDD);
  static const Color textHint = Color(0xFF9980AA);
  static const Color textAmber = Color(0xFFFFBB00);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFF8F00);
  static const Color info = Color(0xFF1976D2);

  // UI Elements
  static const Color divider = Color(0xFF5C0099);
  static const Color shadow = Color(0xFFFFBB00);
  static const Color inputBorder = Color(0xFF7B00CC);
  static const Color inputFill = Color(0xFF280044);

  // Gradient Presets
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF5C0099), Color(0xFF1A0030)],
  );

  static const LinearGradient amberGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFD140), Color(0xFFCC9500)],
  );

  static const RadialGradient splashGradient = RadialGradient(
    center: Alignment.center,
    radius: 0.8,
    colors: [Color(0xFF3D0066), Color(0xFF1A0030)],
  );
}
