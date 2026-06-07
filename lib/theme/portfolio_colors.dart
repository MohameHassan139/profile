import 'package:flutter/material.dart';

class PortfolioColors {
  // Deep space backgrounds
  static const Color bgDarker = Color(0xFF070913);
  static const Color bgDark = Color(0xFF0F1123);
  static const Color bgCard = Color(0xFF161A36);
  static const Color bgGlass = Color(0x1F1A1E3D);
  
  // Neon accents
  static const Color neonCyan = Color(0xFF00F2FE);
  static const Color neonIndigo = Color(0xFF4FACFE);
  static const Color neonMint = Color(0xFF00FF87);
  static const Color neonPink = Color(0xFFFF0844);
  static const Color neonAmber = Color(0xFFFFB300);
  
  // Gradients
  static const Gradient primaryGradient = LinearGradient(
    colors: [neonIndigo, neonCyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient mintGradient = LinearGradient(
    colors: [neonCyan, neonMint],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient pinkGradient = LinearGradient(
    colors: [neonPink, neonIndigo],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Border glow and text colors
  static const Color borderGlow = Color(0x3300F2FE);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);
}
