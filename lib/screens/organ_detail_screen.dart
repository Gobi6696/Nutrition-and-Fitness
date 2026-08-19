import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../models/organ_data_model.dart';
import '../providers/health_data_provider.dart';
import '../widgets/biomarker_chip.dart';
import '../widgets/callout_tag_widget.dart';
import '../widgets/holographic_pedestal.dart';
import '../widgets/organ_metrics_sidebar.dart';
import '../widgets/radial_speedometer_gauge.dart';
import '../widgets/risk_assessment_card.dart';
import 'biomarker_detail_screen.dart';

class OrganDetailScreen extends StatefulWidget {
  final OrganType initialOrgan;

  const OrganDetailScreen({super.key, this.initialOrgan = OrganType.heart});

  @override
  State<OrganDetailScreen> createState() => _OrganDetailScreenState();
}

class _OrganDetailScreenState extends State<OrganDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HealthDataProvider>().selectOrgan(widget.initialOrgan);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthDataProvider>();
    final organData = provider.currentOrganData;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Dynamic Ambient Background Glow (Red for Heart, Green for others)
          Positioned(
            top: -120,
            left: -60,
            right: -60,
            height: 620,
            child: Container(
              decoration: BoxDecoration(
                gradient: organData.type == OrganType.heart
                    ? AppColors.ambientRedGlow
                    : AppColors.ambientGreenGlow,
              ),
            ),
          ),

          // Secondary deep glow layer for richness (matches Figma red shadow depth)
          if (organData.type == OrganType.heart)
            Positioned(
              top: 200,
              left: -80,
              right: -80,
              height: 400,
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 0.9,
                    colors: [Color(0x552B0A0C), Color(0x001C090B)],
                    stops: [0.0, 1.0],
                  ),
                ),
              ),
            ),

          // Main Scrollable Content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),

                    // Top Bar (Back, Phenotype Title, Cyborg Icon)
                    _buildTopBar(context, provider),

                    const SizedBox(height: 16),

                    // Organ Overview Title
                    Text(
                      organData.overviewTitle,
                      style: GoogleFonts.orbitron(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.8,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // 3D Organ Holographic Stage & Organ Sidebar
                    _buildHolographicOrganStage(context, provider, organData),

                    const SizedBox(height: 28),

                    // Condition Score Header (e.g. Heart Condition)
                    Center(
                      child: Text(
                        organData.displayScoreTitle,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.orbitron(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Radial Speedometer Gauge — 3-tier color: red <50, amber 50–75, green >75
                    Center(
                      child: RadialSpeedometerGauge(
                        value: organData.conditionScore,
                        size: 260,
                        activeColor: organData.conditionScore < 50
                            ? AppColors.alertRed
                            : organData.conditionScore <= 75
                            ? AppColors.warningYellow
                            : AppColors.neonGreen,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Organ Health Recommendations Card (contains Strengths & Weaknesses)
                    _buildRecommendationsCard(context, provider, organData),

                    const SizedBox(height: 32),

                    // Chronic Disease Risk Assessment Section
                    _buildRiskAssessmentSection(context, provider, organData),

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

  Widget _buildTopBar(BuildContext context, HealthDataProvider provider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
        ),
        Text(
          provider.isPhenotypeMode ? 'Phenotype' : 'Genotype',
          style: GoogleFonts.orbitron(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 1.0,
          ),
        ),
        GestureDetector(
          onTap: () {
            provider.toggleOrganDrawer();
          },
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: provider.isOrganDrawerOpen
                  ? AppColors.neonCyan.withValues(alpha: 0.2)
                  : const Color(0xFF141A1E),
              border: Border.all(
                color: provider.isOrganDrawerOpen
                    ? AppColors.neonCyan
                    : AppColors.neonCyan.withValues(alpha: 0.5),
                width: provider.isOrganDrawerOpen ? 1.5 : 1.0,
              ),
              boxShadow: provider.isOrganDrawerOpen
                  ? [
                      BoxShadow(
                        color: AppColors.neonCyan.withValues(alpha: 0.4),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ]
                  : [],
            ),
            child: Icon(
              Icons.accessibility_new_rounded,
              color: provider.isOrganDrawerOpen
                  ? Colors.white
                  : AppColors.neonCyan,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHolographicOrganStage(
    BuildContext context,
    HealthDataProvider provider,
    OrganDetailData organData,
  ) {
    return SizedBox(
      height: 420,
      child: ClipRect(
        child: Stack(
          children: [
            // Holographic glowing pedestal at the base
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Center(
                child: HolographicPedestal(
                  width: 280,
                  height: 130,
                  primaryColor: organData.type == OrganType.heart
                      ? const Color(0xFFFF5252)
                      : AppColors.neonCyan,
                ),
              ),
            ),

            // 3D Organ Model in center
            Positioned(
              top: 20,
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset(
                  organData.image3D,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset(organData.iconPath, fit: BoxFit.contain),
                ),
              ),
            ),

            // Dynamic Callout Badges
            if (organData.callouts.isNotEmpty) ...[
              // Top Left Callout
              if (organData.callouts.isNotEmpty)
                Positioned(
                  top: 40,
                  left: 4,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CalloutTagWidget(
                        text: organData.callouts[0].text,
                        borderColor: organData.callouts[0].borderColor,
                        hasViewDetails: organData.callouts[0].hasViewDetails,
                        onViewDetails: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BiomarkerDetailScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      PulsingHotspotDot(
                        color: organData.callouts[0].dotColor,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BiomarkerDetailScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

              // Top Right Callout
              if (organData.callouts.length > 1)
                Positioned(
                  top: 70,
                  right: 12,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PulsingHotspotDot(
                        color: organData.callouts[1].dotColor,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BiomarkerDetailScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      CalloutTagWidget(
                        text: organData.callouts[1].text,
                        borderColor: organData.callouts[1].borderColor,
                        hasViewDetails: organData.callouts[1].hasViewDetails,
                        onViewDetails: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BiomarkerDetailScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

              // Bottom Left Callout — positioned on heart's lower chamber (not pedestal base)
              if (organData.callouts.length > 2)
                Positioned(
                  top: 235,
                  left: 1,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CalloutTagWidget(
                        text: organData.callouts[2].text,
                        borderColor: organData.callouts[2].borderColor,
                        hasViewDetails: organData.callouts[2].hasViewDetails,
                        onViewDetails: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BiomarkerDetailScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      PulsingHotspotDot(
                        color: organData.callouts[2].dotColor,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BiomarkerDetailScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
            ],

            // Floating Organ Metrics Sidebar on the right
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOutCubic,
              top: 0,
              bottom: 0,
              right: provider.isOrganDrawerOpen ? 0 : -220,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: provider.isOrganDrawerOpen ? 1.0 : 0.0,
                child: OrganMetricsSidebar(
                  selectedOrgan: provider.selectedOrgan,
                  isExpanded: true,
                  organDataMap: provider.organDataMap,
                  onOrganSelected: (organ) {
                    provider.selectOrgan(organ);
                  },
                  onToggleExpand: provider.toggleOrganDrawer,
                  onBloodMetricsTap: () {
                    provider.selectOrgan(OrganType.heart);
                  },
                  onHormoneTap: () {
                    provider.selectOrgan(OrganType.brain);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationsCard(
    BuildContext context,
    HealthDataProvider provider,
    OrganDetailData organData,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0F151B).withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.neonCyan.withValues(alpha: 0.5),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonCyan.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            organData.recommendationHeader,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          if (organData.recommendationIntro.isNotEmpty) ...[
            Text(
              organData.recommendationIntro,
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
          ],
          // Numbered bold list (Figma: low-score heart) OR bullet list (normal)
          ...List.generate(organData.recommendations.length, (index) {
            final rec = organData.recommendations[index];
            if (organData.isNumberedList) {
              // Split "Title – description" on em-dash
              final dashIndex = rec.indexOf(' – ');
              final boldPart = dashIndex != -1
                  ? rec.substring(0, dashIndex)
                  : rec;
              final normalPart = dashIndex != -1
                  ? rec.substring(dashIndex + 3)
                  : '';
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${index + 1}. ',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: boldPart,
                              style: GoogleFonts.inter(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                height: 1.45,
                              ),
                            ),
                            if (normalPart.isNotEmpty)
                              TextSpan(
                                text: ' – $normalPart',
                                style: GoogleFonts.inter(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textSecondary,
                                  height: 1.45,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• ',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        rec,
                        style: GoogleFonts.inter(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
          }),
          // Strengths — hidden when conditionScore < 50 (matches Figma heart 30% screen)
          if (organData.strengths.isNotEmpty &&
              organData.conditionScore >= 50) ...[
            const SizedBox(height: 20),
            Text(
              'Strengths :',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: organData.strengths.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                mainAxisExtent: 48,
              ),
              itemBuilder: (context, index) {
                return BiomarkerChip(
                  value: '0.05',
                  label: organData.strengths[index].replaceFirst('0.05 ', ''),
                  isStrength: true,
                  onTap: () {
                    provider.selectBiomarkerByName(
                      'HCV Antibody',
                      '0.05',
                      '< 0.389',
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BiomarkerDetailScreen(),
                      ),
                    );
                  },
                );
              },
            ),
          ],
          if (organData.weaknesses.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Weakness :',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: organData.weaknesses.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                mainAxisExtent: 48,
              ),
              itemBuilder: (context, index) {
                return BiomarkerChip(
                  value: '0.05',
                  label: organData.weaknesses[index].replaceFirst('0.05 ', ''),
                  isStrength: false,
                  onTap: () {
                    provider.selectBiomarkerByName(
                      'HCV Antibody',
                      '0.05',
                      '< 0.389',
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BiomarkerDetailScreen(),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRiskAssessmentSection(
    BuildContext context,
    HealthDataProvider provider,
    OrganDetailData organData,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Chronic ${organData.name} Disease Risk Assessment',
          style: GoogleFonts.orbitron(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 14),
        ...organData.riskAssessment.map((item) {
          return RiskAssessmentCard(
            item: item,
            onTap: () {
              provider.selectBiomarkerByName(
                item.name,
                item.value,
                item.referenceRange,
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const BiomarkerDetailScreen(),
                ),
              );
            },
          );
        }),
      ],
    );
  }
}
