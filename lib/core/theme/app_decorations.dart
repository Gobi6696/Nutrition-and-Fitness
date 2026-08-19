import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppDecorations {
  static BoxDecoration card({
    Color backgroundColor = AppColors.cardSurface,
    Color borderColor = AppColors.borderSubtle,
    double borderRadius = 18,
    List<BoxShadow>? shadows,
  }) {
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: borderColor, width: 1.2),
      boxShadow: shadows ??
          [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
    );
  }

  static BoxDecoration glowingCard({
    required Color glowColor,
    Color backgroundColor = AppColors.cardSurface,
    double borderRadius = 18,
    double glowOpacity = 0.25,
  }) {
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: glowColor.withValues(alpha: 0.7),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: glowColor.withValues(alpha: glowOpacity),
          blurRadius: 18,
          spreadRadius: 1,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  static BoxDecoration pillTag({
    required Color borderColor,
    Color backgroundColor = const Color(0xFF14191D),
    double borderRadius = 24,
  }) {
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: borderColor, width: 1.2),
      boxShadow: [
        BoxShadow(
          color: borderColor.withValues(alpha: 0.2),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  static BoxDecoration riskRow({
    required Color riskColor,
    double borderRadius = 24,
  }) {
    return BoxDecoration(
      color: const Color(0xFF141A1E),
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: riskColor.withValues(alpha: 0.8), width: 1.4),
      boxShadow: [
        BoxShadow(
          color: riskColor.withValues(alpha: 0.15),
          blurRadius: 10,
          spreadRadius: 0,
        ),
      ],
    );
  }
}
