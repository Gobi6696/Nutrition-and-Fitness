import 'package:flutter/material.dart';

class AppColors {
  // Backgrounds
  static const Color background = Color(0xFF070B0E);
  static const Color backgroundDark = Color(0xFF040709);
  static const Color cardSurface = Color(0xFF13181C);
  static const Color cardSurfaceLight = Color(0xFF1B2228);
  static const Color drawerBackground = Color(0xFF1E2428);
  static const Color dialogBackground = Color(0xFF0E1317);

  // Accents & Neon Highlights
  static const Color neonGreen = Color(0xFF00E599);
  static const Color neonCyan = Color(0xFF00D2FF);
  static const Color neonTeal = Color(0xFF00F0FF);
  static const Color warningYellow = Color(0xFFFFC700);
  static const Color warningOrange = Color(0xFFFF8A00);
  static const Color alertRed = Color(0xFFFF4848);
  static const Color alertPink = Color(0xFFFF5277);
  static const Color electricBlue = Color(0xFF1976D2);
  static const Color darkTeal = Color(0xFF0A2B24);

  // Borders & Dividers
  static const Color borderGreen = Color(0xFF1B4D3E);
  static const Color borderGlowGreen = Color(0xFF00E599);
  static const Color borderRed = Color(0xFF5A1E24);
  static const Color borderGlowRed = Color(0xFFFF4848);
  static const Color borderYellow = Color(0xFF5C4700);
  static const Color borderSubtle = Color(0xFF232D34);
  static const Color dividerColor = Color(0xFF1D2830);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9EACB5);
  static const Color textMuted = Color(0xFF647580);
  static const Color textGreen = Color(0xFF00E599);
  static const Color textYellow = Color(0xFFFFC700);
  static const Color textRed = Color(0xFFFF4848);
  static const Color textCyan = Color(0xFF00D2FF);

  // Status Ranges
  static const Color rangeVeryLow = Color(0xFFFF5757);
  static const Color rangeLow = Color(0xFFFF7A66);
  static const Color rangeModerate = Color(0xFFFFD000);
  static const Color rangeOptimal = Color(0xFFCCFF00);
  static const Color rangeHigh = Color(0xFF66E035);
  static const Color rangeVeryHigh = Color(0xFF00B050);

  // Gradients
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A2228),
      Color(0xFF11161A),
    ],
  );

  static const LinearGradient neonGreenGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF00E599),
      Color(0xFF00B87A),
    ],
  );

  static const LinearGradient redRiskGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF421518),
      Color(0xFF1E0E10),
    ],
  );

  static const LinearGradient greenHealthGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0C2B22),
      Color(0xFF071813),
    ],
  );

  static const LinearGradient amberRiskGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF382A0B),
      Color(0xFF1B1405),
    ],
  );

  static const RadialGradient ambientGreenGlow = RadialGradient(
    center: Alignment(0.0, -0.35),
    radius: 0.95,
    colors: [
      Color(0xFF0F4D38),
      Color(0xFF092A1F),
      Color(0xFF071510),
      Color(0xFF070B0E),
    ],
    stops: [0.0, 0.35, 0.65, 1.0],
  );

  static const RadialGradient ambientRedGlow = RadialGradient(
    center: Alignment.topCenter,
    radius: 1.3,
    colors: [
      Color(0xFF751419), // vibrant crimson center
      Color(0xFF420B0F), // rich mid red
      Color(0xFF1E0608), // dark burgundy
      Color(0xFF070B0E), // background fade
    ],
    stops: [0.0, 0.4, 0.75, 1.0],
  );

  static const RadialGradient ambientRedMidGlow = RadialGradient(
    center: Alignment.center,
    radius: 1.1,
    colors: [
      Color(0xFF6B1218), // mid-screen gauge flare
      Color(0xFF38080C),
      Color(0x00070B0E),
    ],
    stops: [0.0, 0.5, 1.0],
  );

  static const RadialGradient ambientRedBottomGlow = RadialGradient(
    center: Alignment.bottomCenter,
    radius: 1.2,
    colors: [
      Color(0xFF550E13), // bottom card flare
      Color(0xFF280608),
      Color(0x00070B0E),
    ],
    stops: [0.0, 0.6, 1.0],
  );

  static const RadialGradient ambientGoldenGlow = RadialGradient(
    center: Alignment(0.0, -0.5),
    radius: 1.35,
    colors: [
      Color(0xFF6B5A08), // vibrant warm golden center
      Color(0xFF453A04), // warm olive-gold
      Color(0xFF231C02), // dark gold-brown fade
      Color(0xFF070B0E), // background base
    ],
    stops: [0.0, 0.38, 0.72, 1.0],
  );

  static const RadialGradient ambientGoldenMidGlow = RadialGradient(
    center: Alignment.center,
    radius: 1.1,
    colors: [
      Color(0xFF524405), // mid-screen flare
      Color(0xFF2E2603),
      Color(0x00070B0E),
    ],
    stops: [0.0, 0.5, 1.0],
  );

  static const RadialGradient ambientGoldenBottomGlow = RadialGradient(
    center: Alignment.bottomCenter,
    radius: 1.2,
    colors: [
      Color(0xFF3D3204), // bottom card flare
      Color(0xFF1E1902),
      Color(0x00070B0E),
    ],
    stops: [0.0, 0.6, 1.0],
  );
}
