import 'package:flutter/material.dart';

/// App color palette - matching the React version exactly
class AppColors {
  // Primary Colors (Rose/Pink Theme)
  static const Color primary = Color(0xFFE11D48); // rose-600
  static const Color primaryLight = Color(0xFFFFF1F2); // rose-50
  static const Color primaryDark = Color(0xFF9F1239); // rose-800
  static const Color primaryHover = Color(0xFFBE123C); // rose-700

  // Accent Colors
  static const Color accent = Color(0xFFF59E0B); // amber-500
  static const Color accentLight = Color(0xFFFEF3C7); // amber-50

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color gray50 = Color(0xFFF9FAFB);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray900 = Color(0xFF111827);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFFF1F2), Color(0xFFFEF3C7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xCC881337), Colors.transparent],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
