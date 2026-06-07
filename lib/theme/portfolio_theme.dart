import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'portfolio_colors.dart';

class PortfolioTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: PortfolioColors.neonCyan,
      scaffoldBackgroundColor: PortfolioColors.bgDarker,
      cardColor: PortfolioColors.bgCard,
      dividerColor: PortfolioColors.textMuted.withOpacity(0.2),
      
      // Text styling
      textTheme: TextTheme(
        displayLarge: GoogleFonts.orbitron(
          color: PortfolioColors.textPrimary,
          fontSize: 48,
          fontWeight: FontWeight.w800,
          letterSpacing: 2.0,
        ),
        displayMedium: GoogleFonts.orbitron(
          color: PortfolioColors.textPrimary,
          fontSize: 32,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
        displaySmall: GoogleFonts.orbitron(
          color: PortfolioColors.textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
        ),
        headlineLarge: GoogleFonts.inter(
          color: PortfolioColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: GoogleFonts.inter(
          color: PortfolioColors.textSecondary,
          fontSize: 16,
          fontWeight: FontWeight.normal,
          height: 1.5,
        ),
        bodyMedium: GoogleFonts.inter(
          color: PortfolioColors.textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.normal,
          height: 1.4,
        ),
        labelLarge: GoogleFonts.orbitron(
          color: PortfolioColors.neonCyan,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.0,
        ),
      ),

      // Scrollbar theme
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: MaterialStateProperty.all(PortfolioColors.neonCyan.withOpacity(0.3)),
        trackColor: MaterialStateProperty.all(Colors.transparent),
        radius: const Radius.circular(8),
      ),

      // Hover and Splash
      hoverColor: PortfolioColors.neonIndigo.withOpacity(0.08),
      splashColor: PortfolioColors.neonCyan.withOpacity(0.1),
    );
  }
  
  // Custom text style for the code terminal CLI
  static TextStyle get terminalStyle {
    return GoogleFonts.firaCode(
      color: PortfolioColors.neonMint,
      fontSize: 13,
      fontWeight: FontWeight.w500,
      height: 1.4,
    );
  }
}
