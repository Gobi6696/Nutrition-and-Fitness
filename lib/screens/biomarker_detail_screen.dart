import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../models/biomarker_model.dart';
import '../providers/health_data_provider.dart';
import '../widgets/semi_circle_range_gauge.dart';

class BiomarkerDetailScreen extends StatefulWidget {
  const BiomarkerDetailScreen({super.key});

  @override
  State<BiomarkerDetailScreen> createState() => _BiomarkerDetailScreenState();
}

class _BiomarkerDetailScreenState extends State<BiomarkerDetailScreen> {
  final Map<int, bool> _expandedState = {0: true, 1: true, 2: true};

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthDataProvider>();
    final biomarker = provider.selectedBiomarker;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Ambient Warm/Amber Glow Background
          Positioned(
            top: -60,
            left: 0,
            right: 0,
            height: 480,
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.1,
                  colors: [
                    Color(0xFF4A3805),
                    Color(0xFF1E1702),
                    Color(0xFF070B0E),
                  ],
                  stops: [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),

                    // Top Bar (Back button & Centered Title)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        Text(
                          biomarker.name,
                          style: GoogleFonts.orbitron(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(width: 48), // Balancing spacer
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Large Digital Measurement & Status Subtitle
                    Text(
                      '${biomarker.value} ${biomarker.unit}',
                      style: GoogleFonts.orbitron(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      biomarker.status,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textMuted,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Semi-Circular Multi-Zone Speedometer Gauge
                    Center(
                      child: SemiCircleRangeGauge(
                        value: biomarker.value,
                        minValue: 0,
                        maxValue: 100,
                        size: 300,
                        statusLabel: biomarker.activeRangeBadge,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // RANGES Header
                    Text(
                      'RANGES',
                      style: GoogleFonts.orbitron(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // RANGES 2x3 Grid (Matching Figma exactly)
                    _buildRangesGrid(biomarker.ranges),

                    const SizedBox(height: 32),

                    // Parameters that are generally impacted title
                    Text(
                      biomarker.parametersTitle,
                      style: GoogleFonts.inter(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                        letterSpacing: 0.2,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Impacted Parameters List (Accordions)
                    ...List.generate(biomarker.impactedParameters.length, (index) {
                      final param = biomarker.impactedParameters[index];
                      final isExpanded = _expandedState[index] ?? true;

                      return _buildParameterAccordionCard(
                        index: index,
                        parameter: param,
                        isExpanded: isExpanded,
                        onToggle: () {
                          setState(() {
                            _expandedState[index] = !isExpanded;
                          });
                        },
                      );
                    }),

                    const SizedBox(height: 28),

                    // ABOUT LDL CHOLESTEROL Section
                    Text(
                      biomarker.aboutTitle,
                      style: GoogleFonts.orbitron(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.8,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      biomarker.aboutDescription,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                        height: 1.55,
                      ),
                    ),

                    const SizedBox(height: 48),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRangesGrid(List<RangeTier> ranges) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: ranges.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 14,
        childAspectRatio: 2.3,
      ),
      itemBuilder: (context, index) {
        final tier = ranges[index];
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF0F1418),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF1E2830)),
          ),
          child: Row(
            children: [
              // Glowing Color Square
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: tier.color,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: [
                    BoxShadow(
                      color: tier.color.withValues(alpha: 0.4),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Value & Tier Name
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      tier.label,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      tier.tierName,
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textMuted,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildParameterAccordionCard({
    required int index,
    required ImpactedParameter parameter,
    required bool isExpanded,
    required VoidCallback onToggle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF141A1E),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF26333D), width: 1.2),
      ),
      child: Column(
        children: [
          // Header Row
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E2830),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.warningYellow.withValues(alpha: 0.4)),
                    ),
                    child: const Icon(
                      Icons.verified_outlined,
                      color: AppColors.warningYellow,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      parameter.title,
                      style: GoogleFonts.inter(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                    color: AppColors.textSecondary,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
          // Expanded Content
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.only(left: 64, right: 16, bottom: 14),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  parameter.description,
                  style: GoogleFonts.inter(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
