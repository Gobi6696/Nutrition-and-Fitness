import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  // Futuristic display font for Titles & Screen Headers
  static TextStyle displayHeader({Color color = AppColors.textPrimary}) {
    return GoogleFonts.orbitron(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: color,
      letterSpacing: 1.2,
    );
  }

  static TextStyle screenTitle({Color color = AppColors.textPrimary}) {
    return GoogleFonts.orbitron(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: color,
      letterSpacing: 1.0,
    );
  }

  static TextStyle sectionTitle({Color color = AppColors.textPrimary}) {
    return GoogleFonts.orbitron(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: color,
      letterSpacing: 0.8,
    );
  }

  // Digital readout numbers (gauges, metrics values)
  static TextStyle digitalDisplayLarge({Color color = AppColors.textPrimary}) {
    return GoogleFonts.orbitron(
      fontSize: 38,
      fontWeight: FontWeight.w800,
      color: color,
      letterSpacing: 1.5,
    );
  }

  static TextStyle digitalDisplayMedium({Color color = AppColors.textPrimary}) {
    return GoogleFonts.orbitron(
      fontSize: 26,
      fontWeight: FontWeight.w700,
      color: color,
      letterSpacing: 1.2,
    );
  }

  static TextStyle digitalDisplaySmall({Color color = AppColors.textPrimary}) {
    return GoogleFonts.orbitron(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: color,
      letterSpacing: 1.0,
    );
  }

  // Subtitles and Card headers
  static TextStyle cardHeader({Color color = AppColors.textPrimary}) {
    return GoogleFonts.inter(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: color,
      letterSpacing: 0.2,
    );
  }

  // Body and Description text
  static TextStyle bodyText({Color color = AppColors.textSecondary, double height = 1.45}) {
    return GoogleFonts.inter(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: color,
      height: height,
    );
  }

  static TextStyle bodyTextBold({Color color = AppColors.textPrimary}) {
    return GoogleFonts.inter(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  // Small labels & callouts
  static TextStyle calloutTag({Color color = AppColors.textPrimary}) {
    return GoogleFonts.inter(
      fontSize: 11,
      fontWeight: FontWeight.w600,
      color: color,
      letterSpacing: 0.1,
    );
  }

  static TextStyle chipLabel({Color color = AppColors.textPrimary}) {
    return GoogleFonts.inter(
      fontSize: 10,
      fontWeight: FontWeight.w600,
      color: color,
      letterSpacing: 0.2,
    );
  }

  static TextStyle rangeLabel({Color color = AppColors.textSecondary}) {
    return GoogleFonts.inter(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      color: color,
      letterSpacing: 0.5,
    );
  }
}
