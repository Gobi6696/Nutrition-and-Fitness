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
import 'my_page/blood_health_overview_screen.dart';
import 'my_page/dopamine_hormone_screen.dart';
import 'my_page/gene_to_health_screen.dart';
import 'my_page/genotype_wellness_screen.dart';
import 'my_page/slc6a4_heart_score_screen.dart';
import 'organ_detail_screen.dart';

class HeartConditionOverviewScreen extends StatefulWidget {
  const HeartConditionOverviewScreen({super.key});

  @override
  State<HeartConditionOverviewScreen> createState() =>
      _HeartConditionOverviewScreenState();
}

class _HeartConditionOverviewScreenState
    extends State<HeartConditionOverviewScreen> {
  final OrganDetailData organData =
      OrganDataProvider.getHeartConditionOptimalData();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthDataProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Dynamic Top Ambient Green Glow
          Positioned(
            top: -120,
            left: -60,
            right: -60,
            height: 680,
            child: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.ambientGreenGlow,
              ),
            ),
          ),

          // 2. Mid Ambient Light Flare (Behind Gauge section)
          Positioned(
            top: 400,
            left: -80,
            right: -80,
            height: 520,
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.8,
                  colors: [
                    const Color(0xFF00FF7F).withValues(alpha: 0.12),
                    const Color(0xFF00381C).withValues(alpha: 0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // 3. Lower Ambient Glow
          Positioned(
            bottom: 0,
            left: -80,
            right: -80,
            height: 600,
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, 0.6),
                  radius: 0.9,
                  colors: [
                    const Color(0xFF00FF7F).withValues(alpha: 0.08),
                    const Color(0xFF061A13).withValues(alpha: 0.04),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Main Scrollable Content with Horizontal Swipe Gesture Navigation
          SafeArea(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onHorizontalDragEnd: (details) {
                if (details.primaryVelocity != null &&
                    details.primaryVelocity! > 200) {
                  // Swiped Right -> Smooth Slide Transition back to Heart Attack Screen
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (
                          context,
                          animation,
                          secondaryAnimation,
                        ) => const OrganDetailScreen(
                          initialOrgan: OrganType.heart,
                        ),
                        transitionsBuilder: (
                          context,
                          animation,
                          secondaryAnimation,
                          child,
                        ) {
                          const begin = Offset(-1.0, 0.0);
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

                    // 3D Organ Holographic Stage & Callouts
                    _buildHolographicOrganStage(context, provider, organData),

                    const SizedBox(height: 28),

                    // Condition Score Header: "Heart Condition"
                    Center(
                      child: Text(
                        organData.scoreTitle,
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

                    // Radial Speedometer Gauge — 76% (Neon Green)
                    Center(
                      child: RadialSpeedometerGauge(
                        value: organData.conditionScore,
                        size: 260,
                        activeColor: AppColors.neonGreen,
                      ),
                    ),

                    // Futuristic Glowing Green Horizon Arc
                    Transform.translate(
                      offset: const Offset(0, -16),
                      child: const GlowingHorizonArc(
                        leftColor: Color(0xFF00E599),
                        centerColor: Color(0xFF00FF7F),
                        rightColor: Color(0xFF00E599),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Organ Health Recommendations Card (contains Strengths & Weaknesses)
                    _buildRecommendationsCard(context, provider, organData),

                    const SizedBox(height: 32),

                    // Chronic Heart Disease Risk Assessment Section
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

          // Floating Organ Metrics Sidebar on the right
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
                  Navigator.pop(context);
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
        // Cyborg / Sidebar Toggle Button
        IconButton(
          onPressed: provider.toggleOrganDrawer,
          icon: Image.asset(
            AppAssets.sideIcon,
            width: 28,
            height: 28,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.view_sidebar_rounded,
              color: Colors.white,
              size: 24,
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

            // Holographic glowing pedestal at the base
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Center(
                child: HolographicPedestal(
                  width: 250,
                  height: 110,
                  primaryColor: const Color(0xFFFF8A30),
                ),
              ),
            ),

            // 3D Organ Model — exact same size & float position as heart attack screen
            Positioned(
              top: 25,
              bottom: 155,
              left: 30,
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

            // Dynamic Callout Badges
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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F1519),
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
          // Bullet list recommendations
          ...List.generate(organData.recommendations.length, (index) {
            final rec = organData.recommendations[index];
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
          }),
          // Strengths Section (6 chips)
          if (organData.strengths.isNotEmpty) ...[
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
          // Weakness Section (6 chips)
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
          'Chronic Heart Disease Risk Assessment',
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
