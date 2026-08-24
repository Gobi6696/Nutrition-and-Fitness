import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_colors.dart';
import '../models/organ_data_model.dart';
import '../providers/health_data_provider.dart';
import '../widgets/biomarker_chip.dart';
import '../widgets/callout_tag_widget.dart';
import '../widgets/glowing_horizon_arc.dart';
import '../widgets/holographic_pedestal.dart';
import '../widgets/organ_metrics_sidebar.dart';
import '../widgets/radial_speedometer_gauge.dart';
import '../widgets/risk_assessment_card.dart';
import 'biomarker_detail_screen.dart';
import 'heart_condition_overview_screen.dart';
import 'my_page/blood_health_overview_screen.dart';
import 'my_page/dopamine_hormone_screen.dart';
import 'my_page/gene_to_health_screen.dart';
import 'my_page/genotype_wellness_screen.dart';
import 'my_page/slc6a4_heart_score_screen.dart';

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
          // 1. Dynamic Top Ambient Background Glow (Red for Heart, Golden for Lungs, Green for others)
          Positioned(
            top: -120,
            left: -60,
            right: -60,
            height: 680,
            child: Container(
              decoration: BoxDecoration(
                gradient: organData.type == OrganType.heart
                    ? AppColors.ambientRedGlow
                    : organData.type == OrganType.lungs
                    ? AppColors.ambientGoldenGlow
                    : AppColors.ambientGreenGlow,
              ),
            ),
          ),

          // 2. Mid Ambient Light Flare (Behind Gauge section)
          if (organData.type == OrganType.heart)
            Positioned(
              top: 400,
              left: -80,
              right: -80,
              height: 520,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.ambientRedMidGlow,
                ),
              ),
            )
          else if (organData.type == OrganType.lungs)
            Positioned(
              top: 400,
              left: -80,
              right: -80,
              height: 520,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.ambientGoldenMidGlow,
                ),
              ),
            ),

          // 3. Lower Ambient Glow (Behind Recommendations & Risk Cards)
          if (organData.type == OrganType.heart)
            Positioned(
              bottom: 0,
              left: -80,
              right: -80,
              height: 600,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.ambientRedBottomGlow,
                ),
              ),
            )
          else if (organData.type == OrganType.lungs)
            Positioned(
              bottom: 0,
              left: -80,
              right: -80,
              height: 600,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.ambientGoldenBottomGlow,
                ),
              ),
            ),

          // Main Scrollable Content with Horizontal Swipe Gesture Navigation
          SafeArea(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onHorizontalDragEnd: (details) {
                if (organData.type == OrganType.heart &&
                    organData.conditionScore < 50) {
                  if (details.primaryVelocity != null &&
                      details.primaryVelocity! < -200) {
                    // Swiped Left -> Smooth Slide Transition to HeartConditionOverviewScreen
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            const HeartConditionOverviewScreen(),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                              const begin = Offset(1.0, 0.0);
                              const end = Offset.zero;
                              const curve = Curves.easeInOutCubic;
                              var tween = Tween(
                                begin: begin,
                                end: end,
                              ).chain(CurveTween(curve: curve));
                              return SlideTransition(
                                position: animation.drive(tween),
                                child: child,
                              );
                            },
                      ),
                    );
                  }
                }
              },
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

                      // Futuristic Glowing Horizon Arc (matching condition score theme)
                      Transform.translate(
                        offset: const Offset(0, -16),
                        child: GlowingHorizonArc(
                          leftColor: organData.conditionScore < 50
                              ? const Color(0xFFFF2222)
                              : organData.conditionScore <= 75
                              ? const Color(0xFFFF8A00)
                              : const Color(0xFF00E599),
                          centerColor: organData.conditionScore < 50
                              ? const Color(0xFFFF4848)
                              : organData.conditionScore <= 75
                              ? const Color(0xFFFFC700)
                              : const Color(0xFF00FF7F),
                          rightColor: organData.conditionScore < 50
                              ? const Color(0xFFFF2222)
                              : organData.conditionScore <= 75
                              ? AppColors.warningYellow
                              : AppColors.neonGreen,
                        ),
                      ),

                      const SizedBox(height: 16),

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
          ),

          // Outside Tap Barrier: Dismisses sidebar when touching anywhere outside
          if (provider.isOrganDrawerOpen)
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: provider.closeOrganDrawer,
                child: Container(color: Colors.black.withValues(alpha: 0.4)),
              ),
            ),

          // Floating Organ Metrics Sidebar on the right (starting from Phenotype top bar level)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            top: MediaQuery.of(context).padding.top + 55,
            bottom: 24,
            right: provider.isOrganDrawerOpen ? 0 : -225,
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
                onHormoneOptionSelected: (option) {
                  provider.closeOrganDrawer();
                  switch (option) {
                    case HormoneOption.slc6a4Heart:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const Slc6a4HeartScoreScreen(),
                        ),
                      );
                      break;
                    case HormoneOption.dopamine:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DopamineHormoneScreen(),
                        ),
                      );
                      break;
                    case HormoneOption.geneToHealth:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const GeneToHealthScreen(),
                        ),
                      );
                      break;
                    case HormoneOption.genotypeWellness:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const GenotypeWellnessScreen(),
                        ),
                      );
                      break;
                  }
                },
                onToggleExpand: provider.toggleOrganDrawer,
                onBloodMetricsTap: () {
                  provider.closeOrganDrawer();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const BloodHealthOverviewScreen(),
                    ),
                  );
                },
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
          child: SizedBox(
            width: 38,
            height: 38,
            child: Center(
              child: Image.asset(
                AppAssets.sideIcon,
                width: 28,
                height: 28,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.accessibility_new_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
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
            // Glowing redRectangle image in the gap between pedestal and organ (behind pedestal)
            Positioned(
              bottom: 45,
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset(
                  AppAssets.redRectangle,
                  width: 240,
                  height: 200,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
            ),

            // Holographic glowing pedestal at the base (rotator.png center frame)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Center(
                child: HolographicPedestal(
                  width: 250,
                  height: 110,
                  primaryColor: organData.type == OrganType.heart
                      ? const Color(0xFFFF8A30)
                      : organData.type == OrganType.lungs
                      ? const Color(0xFFFFB703)
                      : AppColors.neonCyan,
                ),
              ),
            ),

            // 3D Organ Model — smaller, floats above pedestal with clear gap
            Positioned(
              top: 25,
              bottom: 155, // increased gap — heart floats higher above pedestal
              left: 30, // side margins to make heart smaller
              right: 30,
              child: Center(
                child: Image.asset(
                  organData.image3D,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset(organData.iconPath, fit: BoxFit.contain),
                ),
              ),
            ),

            // Dynamic Callout Badges with organ-specific custom positions
            ...organData.callouts.map((callout) {
              return Positioned(
                top: callout.top,
                bottom: callout.bottom,
                left: callout.left,
                right: callout.right,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: callout.isDotFirst
                      ? [
                          Transform.translate(
                            offset: Offset(
                              callout.dotOffsetX,
                              callout.dotOffsetY,
                            ),
                            child: PulsingHotspotDot(
                              color: callout.dotColor,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const BiomarkerDetailScreen(),
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(width: callout.dotSpacing),
                          CalloutTagWidget(
                            text: callout.text,
                            borderColor: callout.borderColor,
                            hasViewDetails: callout.hasViewDetails,
                            onViewDetails: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const BiomarkerDetailScreen(),
                                ),
                              );
                            },
                          ),
                        ]
                      : [
                          CalloutTagWidget(
                            text: callout.text,
                            borderColor: callout.borderColor,
                            hasViewDetails: callout.hasViewDetails,
                            onViewDetails: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const BiomarkerDetailScreen(),
                                ),
                              );
                            },
                          ),
                          SizedBox(width: callout.dotSpacing),
                          Transform.translate(
                            offset: Offset(
                              callout.dotOffsetX,
                              callout.dotOffsetY,
                            ),
                            child: PulsingHotspotDot(
                              color: callout.dotColor,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const BiomarkerDetailScreen(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                ),
              );
            }),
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
    final isRedTheme =
        organData.type == OrganType.heart || organData.conditionScore < 50;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isRedTheme
            ? null
            : const Color(0xFF0F151B).withValues(alpha: 0.9),
        gradient: isRedTheme
            ? const RadialGradient(
                center: Alignment(-0.5, -0.6),
                radius: 1.4,
                colors: [
                  Color(0xFF5A1218), // Vibrant crimson red highlight
                  Color(0xFF33090D), // Mid burgundy red
                  Color(0xFF140305), // Deep dark base
                ],
                stops: [0.0, 0.45, 1.0],
              )
            : null,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isRedTheme
              ? const Color(0xFFFF4848).withValues(alpha: 0.45)
              : AppColors.neonCyan.withValues(alpha: 0.5),
          width: 1.2,
        ),
        boxShadow: isRedTheme
            ? [
                BoxShadow(
                  color: const Color(0xFFFF2A2A).withValues(alpha: 0.28),
                  blurRadius: 28,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: const Color(0xFF8B0000).withValues(alpha: 0.40),
                  blurRadius: 18,
                  spreadRadius: -2,
                ),
              ]
            : [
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
                                fontWeight: FontWeight.w400,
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
                                  color: Colors.white,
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
