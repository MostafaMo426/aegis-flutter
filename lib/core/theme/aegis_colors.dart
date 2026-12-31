import 'package:flutter/material.dart';

/// Design tokens transcribed directly from the approved AEGIS Design System
/// Specification. Every value here traces back to that document — this file
/// intentionally contains no new design decisions of its own.
class AegisColors {
  AegisColors._();

  // Neutrals — §2.1 of the Design System Spec.
  static const Color bgBase = Color(0xFF080D16);
  static const Color bgSidebar = Color(0xFF070C13);
  static const Color surfaceCard = Color(0xFF11152A);
  static const Color surfaceCardHover = Color(0xFF161B33);
  static const Color surfaceNavActive = Color(0xFF16122B);
  static const Color borderSubtle = Color(0xFF1C2030);
  static const Color textPrimary = Color(0xFFE7E8F2);
  static const Color textSecondary = Color(0xFF9195B5);
  static const Color textTertiary = Color(0xFF4B4C4F);

  // Primary accent — violet.
  static const Color violet400 = Color(0xFF9D4EDD);
  static const Color violet700 = Color(0xFF3E1C74);

  // Functional accents.
  static const Color cyan400 = Color(0xFF22D3EE);
  static const Color rose400 = Color(0xFFF0429B);
  static const Color green400 = Color(0xFF22C55E);
  static const Color amber400 = Color(0xFFF59E0B);
  static const Color red400 = Color(0xFFEF4444);
}

class AegisSpacing {
  AegisSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double xxxxl = 40;
}

class AegisRadius {
  AegisRadius._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double full = 999;
}

class AegisMotion {
  AegisMotion._();

  static const Duration fast = Duration(milliseconds: 120);
  static const Duration standard = Duration(milliseconds: 240);
  static const Duration ring = Duration(milliseconds: 600);
}
