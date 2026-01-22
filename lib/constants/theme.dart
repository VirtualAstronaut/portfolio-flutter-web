import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Professional terminal theme colors - muted and elegant
class AppColors {
  AppColors._();

  // Text colors
  static const primaryText = Color(0xFFC9D1D9); // Soft white for main text
  static const secondaryText = Color(0xFF8B949E); // Muted gray for labels
  static const dimText = Color(0xFF6E7681); // Dim gray for separators

  // Accent colors
  static const accentBlue = Color(0xFF58A6FF); // Soft blue for links
  static const accentTeal = Color(0xFF56D4DD); // Muted teal for highlights
  static const accentGold = Color(0xFFD29922); // Subtle gold for section titles
  static const accentGreen = Color(0xFF7EE787); // Soft green for name/status
  static const accentPurple = Color(0xFFBC8CFF); // Muted purple for markers
  static const accentOrange = Color(0xFFF0883E); // Soft orange for bullets
  static const accentRed = Color(0xFFF85149); // Red for glitch effect

  // Background colors
  static const terminalBg = Color(0xFF0D1117); // GitHub dark background
  static const terminalBgLight = Color(0xFF161B22); // Slightly lighter bg
  static const terminalBorder = Color(0xFF30363D); // Subtle border color
}

/// Builds the terminal-style theme for the portfolio
ThemeData buildTerminalTheme() {
  return ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppColors.terminalBg,
    textTheme: GoogleFonts.jetBrainsMonoTextTheme(
      const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          letterSpacing: 4,
          color: AppColors.primaryText,
        ),
        displayMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          letterSpacing: 2,
          color: AppColors.primaryText,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: AppColors.accentTeal,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.primaryText,
        ),
        bodyLarge: TextStyle(
          fontSize: 14,
          height: 1.7,
          color: AppColors.primaryText,
        ),
        bodyMedium: TextStyle(fontSize: 14, color: AppColors.secondaryText),
        bodySmall: TextStyle(fontSize: 12, color: AppColors.secondaryText),
        labelMedium: TextStyle(fontSize: 12, color: AppColors.dimText),
        labelSmall: TextStyle(fontSize: 11, color: AppColors.dimText),
      ),
    ),
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accentBlue,
      secondary: AppColors.accentTeal,
      surface: AppColors.terminalBgLight,
      onSurface: AppColors.primaryText,
      error: AppColors.accentRed,
    ),
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(AppColors.terminalBorder),
      trackColor: WidgetStateProperty.all(AppColors.terminalBgLight),
      radius: const Radius.circular(2),
      thickness: WidgetStateProperty.all(8),
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppColors.accentBlue,
      selectionColor: Color(0x4058A6FF),
      selectionHandleColor: AppColors.accentBlue,
    ),
  );
}
