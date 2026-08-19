import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../models/organ_data_model.dart';

class RiskAssessmentCard extends StatelessWidget {
  final RiskMetricItem item;
  final VoidCallback? onTap;

  const RiskAssessmentCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF13191D),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: item.statusColor.withValues(alpha: 0.75),
            width: 1.3,
          ),
          boxShadow: [
            BoxShadow(
              color: item.statusColor.withValues(alpha: 0.15),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Shield / Verification Icon Badge
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF1B242B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: item.statusColor.withValues(alpha: 0.3),
                ),
              ),
              child: Icon(
                Icons.verified_outlined,
                color: item.statusColor,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            // Metric Name & Reference Range
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: GoogleFonts.inter(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.referenceRange,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            // Large Digital Value
            Text(
              item.value,
              style: GoogleFonts.orbitron(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: item.statusColor,
                letterSpacing: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
