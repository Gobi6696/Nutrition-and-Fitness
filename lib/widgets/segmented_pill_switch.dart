import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
      width: 290,
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF000000),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          // Animated Active Grey Slider Pill (No green border)
          AnimatedAlign(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOutCubic,
            alignment: isPhenotype ? Alignment.centerRight : Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              heightFactor: 1.0,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF262C32),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),

          // Clickable Text Labels (Both crisp white in Orbitron font)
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
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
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
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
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
