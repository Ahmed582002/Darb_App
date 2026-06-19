import 'package:flutter/material.dart';

class AppColors {
  // ── Brand ─────────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFFF2B705);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFFFD54F), primary, Color(0xFFD99A00)],
  );

  // ── Semantic ──────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF22C55E);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // ── Light theme ───────────────────────────────────────────────────────────
  static const Color scaffoldBackground = Color(0xFFF8F8F8);
  static const Color card = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF171A22);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color icon = Color(0xFF171A22);
  static const Color border = Color(0xFFE5E7EB);
  static const Color shadow = Color(0x26000000);

  // ── Dark theme ────────────────────────────────────────────────────────────
  static const Color darkScaffoldBackground = Color(0xFF0F1117);
  static const Color darkCard = Color(0xFF1A1D27);
  static const Color darkSurface = Color(0xFF242838);
  static const Color darkTextPrimary = Color(0xFFF5F5F5);
  static const Color darkTextSecondary = Color(0xFF9CA3AF);
  static const Color darkIcon = Color(0xFFF5F5F5);
  static const Color darkBorder = Color(0xFF2D3348);
  static const Color darkShadow = Color(0x40000000);
}
