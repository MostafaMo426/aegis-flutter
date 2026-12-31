import 'package:flutter/material.dart';
import 'aegis_colors.dart';

/// Assembles the tokens in [AegisColors]/[AegisSpacing]/[AegisRadius] into a
/// single Flutter [ThemeData]. Screens should pull colors/spacing from the
/// token files directly for anything bespoke, and rely on this ThemeData for
/// what standard Material widgets read automatically (AppBar, Card, TextTheme).
class AegisTheme {
  AegisTheme._();

  static ThemeData get dark {
    const scheme = ColorScheme.dark(
      primary: AegisColors.violet400,
      secondary: AegisColors.cyan400,
      error: AegisColors.red400,
      surface: AegisColors.surfaceCard,
      onSurface: AegisColors.textPrimary,
      onPrimary: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: AegisColors.bgBase,
      fontFamily: 'Inter',
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: AegisColors.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          color: AegisColors.textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        bodyMedium: TextStyle(
          color: AegisColors.textSecondary,
          fontSize: 14,
        ),
        labelSmall: TextStyle(
          color: AegisColors.textTertiary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: AegisColors.surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AegisColors.borderSubtle, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AegisColors.bgBase,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AegisColors.textPrimary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AegisColors.violet700,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AegisColors.textPrimary,
          side: const BorderSide(color: AegisColors.borderSubtle),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AegisColors.bgSidebar,
        indicatorColor: AegisColors.surfaceNavActive,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(color: AegisColors.textSecondary, fontSize: 11),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AegisColors.borderSubtle,
        thickness: 1,
      ),
    );
  }
}
