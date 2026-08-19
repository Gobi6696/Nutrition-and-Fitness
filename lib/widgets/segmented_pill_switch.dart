import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class SegmentedPillSwitch extends StatelessWidget {
  final bool isPhenotype;
  final Function(bool) onModeChanged;

  const SegmentedPillSwitch({
    super.key,
    required this.isPhenotype,
    required this.onModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF0C1014),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF1E2830), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Animated Active Slider Pill
          AnimatedAlign(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOutCubic,
            alignment: isPhenotype ? Alignment.centerRight : Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              heightFactor: 1.0,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1A2228),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.neonGreen.withValues(alpha: 0.6),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.neonGreen.withValues(alpha: 0.2),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Clickable Text Labels
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onModeChanged(false),
                  behavior: HitTestBehavior.opaque,
                  child: Center(
                    child: Text(
                      'Genotype',
                      style: GoogleFonts.orbitron(
                        fontSize: 13,
                        fontWeight: !isPhenotype ? FontWeight.w700 : FontWeight.w500,
                        color: !isPhenotype ? Colors.white : AppColors.textMuted,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => onModeChanged(true),
                  behavior: HitTestBehavior.opaque,
                  child: Center(
                    child: Text(
                      'Phenotype',
                      style: GoogleFonts.orbitron(
                        fontSize: 13,
                        fontWeight: isPhenotype ? FontWeight.w700 : FontWeight.w500,
                        color: isPhenotype ? Colors.white : AppColors.textMuted,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
