import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class BiomarkerChip extends StatelessWidget {
  final String value;
  final String label;
  final bool isStrength;
  final VoidCallback? onTap;

  const BiomarkerChip({
    super.key,
    required this.value,
    required this.label,
    this.isStrength = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = isStrength ? AppColors.neonGreen : AppColors.alertRed;
    final valueColor = isStrength ? AppColors.neonGreen : const Color(0xFFFF5252);
    final bgColor = isStrength
        ? const Color(0xFF061A13)
        : const Color(0xFF1E0A0C);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 1.2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: valueColor,
                ),
              ),
            ),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
