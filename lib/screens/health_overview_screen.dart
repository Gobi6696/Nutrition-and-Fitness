import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_colors.dart';
import '../models/organ_data_model.dart';
import '../providers/health_data_provider.dart';
import '../widgets/activity_curve_chart.dart';
import '../widgets/biomarker_chip.dart';
import '../widgets/callout_tag_widget.dart';
import '../widgets/dna_score_card.dart';
import '../widgets/glowing_horizon_arc.dart';
import '../widgets/holographic_pedestal.dart';
import '../widgets/organ_metrics_sidebar.dart';
import '../widgets/radial_speedometer_gauge.dart';
import '../widgets/segmented_pill_switch.dart';
import 'biomarker_detail_screen.dart';
import 'my_page/blood_health_overview_screen.dart';
import 'my_page/dopamine_hormone_screen.dart';
import 'my_page/gene_to_health_screen.dart';
import 'my_page/genotype_wellness_screen.dart';
import 'my_page/slc6a4_heart_score_screen.dart';
import 'organ_detail_screen.dart';

class HealthOverviewScreen extends StatelessWidget {
  const HealthOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthDataProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Top Center Vertical Light Beam (focused in center behind body down to dopamine switch)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 800,
            child: IgnorePointer(
              child: CustomPaint(painter: CenterVerticalGreenBeamPainter()),
            ),
          ),

          // Bottom Left Corner Neon Green Ambient Glow
          Positioned(
            bottom: -50,
            left: -50,
            width: 320,
            height: 320,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  center: Alignment.bottomLeft,
                  radius: 0.85,
                  colors: [
                    const Color(0xFF00FF7F).withValues(alpha: 0.55),
                    const Color(0xFF00E599).withValues(alpha: 0.25),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.45, 1.0],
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 12),

                    // Top Bar (Back, Title, Cyborg Icon)
                    _buildTopBar(context, provider),

                    const SizedBox(height: 20),

                    // Genotype / Phenotype Switch
                    Center(
                      child: SegmentedPillSwitch(
                        isPhenotype: provider.isPhenotypeMode,
                        onModeChanged: provider.setPhenotypeMode,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Health Conditions Overview Section Header
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        provider.isPhenotypeMode
                            ? 'Health Conditions Overview'
                            : 'Genomic Profile & Variants',
                        style: GoogleFonts.orbitron(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // 3D Human Anatomy Holographic Stage & Organ Sidebar
                    _buildHolographicBodyStage(context, provider),

                    const SizedBox(height: 32),

                    // Activity Spline Chart (Dopamine / Serotonin)
                    ActivityCurveChart(
                      model: provider.currentActivityChart,
                      onMetricChanged: provider.selectActivityMetric,
                    ),

                    const SizedBox(height: 32),

                    // Genomic / Hyperprolactinemia Section
                    const DnaScoreCard(),

                    const SizedBox(height: 36),

                    // Immune System Strength Section
                    Text(
                      'Immune system strength',
                      style: GoogleFonts.orbitron(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Radial Speedometer Gauge (30%)
                    Center(
                      child: RadialSpeedometerGauge(
                        value: 30,
                        size: 260,
                        activeColor: AppColors.alertRed,
                      ),
                    ),

                    // Glowing Horizon Arc (Red Horizon Curve)
                    Transform.translate(
                      offset: const Offset(0, -16),
                      child: const GlowingHorizonArc(
                        leftColor: Color(0xFFFF3B30),
                        centerColor: Color(0xFFFF4848),
                        rightColor: Color(0xFFFF3B30),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Immune System Recommendations Card
                    _buildImmuneRecommendationsCard(context, provider),

                    const SizedBox(height: 48),
                  ],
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

          // Floating Organ Metrics Sidebar on the right (starting from Phenotype tab level)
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
                selectedOrgan: null,
                isExpanded: true,
                organDataMap: provider.organDataMap,
                onOrganSelected: (organ) {
                  provider.selectOrgan(organ);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrganDetailScreen(initialOrgan: organ),
                    ),
                  );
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
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Health Data Hub - Main Dashboard'),
                  duration: Duration(seconds: 1),
                ),
              );
            }
          },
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

  Widget _buildHolographicBodyStage(
    BuildContext context,
    HealthDataProvider provider,
  ) {
    return SizedBox(
      height: 480,
      child: ClipRect(
        child: Stack(
          children: [
            // Glowing blueRectangle Hologram Light Beam between pedestal and body model (behind pedestal)
            Positioned(
              bottom: 45,
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset(
                  AppAssets.blueRectangle,
                  width: 240,
                  height: 130,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
            ),

            // Holographic glowing pedestal (rotator.png center frame)
            const Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Center(
                child: HolographicPedestal(
                  width: 250,
                  height: 110,
                  primaryColor: AppColors.neonCyan,
                ),
              ),
            ),

            // 3D Human Anatomy Body Model — floats above pedestal
            Positioned(
              top: 20,
              bottom: 70, // clear gap above pedestal
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset(
                  AppAssets.bodyModel,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    AppAssets.bodyModelAlt,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.person,
                      size: 200,
                      color: AppColors.neonCyan,
                    ),
                  ),
                ),
              ),
            ),

            // Floating Callout: Chronic Lungs Problem (Left chest hotspot)
            Positioned(
              top: 110,
              left: 4,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CalloutTagWidget(
                    text: 'Chronics Lungs\nProblem',
                    borderColor: AppColors.alertRed,
                    onTap: () {
                      provider.selectOrgan(OrganType.lungs);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OrganDetailScreen(
                            initialOrgan: OrganType.lungs,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  PulsingHotspotDot(
                    color: AppColors.alertRed,
                    onTap: () {
                      provider.selectOrgan(OrganType.lungs);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OrganDetailScreen(
                            initialOrgan: OrganType.lungs,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Floating Callout: Recovery slight pain in the left side neck
            Positioned(
              top: 35,
              right: 0,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PulsingHotspotDot(
                    color: AppColors.neonGreen,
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
                    text: 'Recovery slight\npain in the left\nside neck.',
                    borderColor: AppColors.neonGreen,
                    hasViewDetails: true,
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

            // Floating Callout: Knee Problems (Lower body hotspot)
            Positioned(
              bottom: 190,
              left: 4,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CalloutTagWidget(
                    text: 'Knee Problems',
                    borderColor: AppColors.alertRed,
                    onTap: () {
                      provider.selectOrgan(OrganType.bones);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OrganDetailScreen(
                            initialOrgan: OrganType.bones,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  PulsingHotspotDot(
                    color: AppColors.alertRed,
                    onTap: () {
                      provider.selectOrgan(OrganType.bones);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OrganDetailScreen(
                            initialOrgan: OrganType.bones,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImmuneRecommendationsCard(
    BuildContext context,
    HealthDataProvider provider,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF00D2FF).withValues(alpha: 0.8),
          width: 1.4,
        ),
        gradient: const RadialGradient(
          center: Alignment(0.45, -0.25),
          radius: 1.15,
          colors: [
            Color(0xFF0E384D), // cyan-blue ambient beam
            Color(0xFF092230),
            Color(0xFF060B0E),
          ],
          stops: [0.0, 0.45, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D2FF).withValues(alpha: 0.22),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'Immune System Recommendation:',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Maintaining a strong immune system is essential for overall health and protection against illness.',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'We recommend:',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          _buildBulletItem(
            'Eating a balanced diet rich in fruits, vegetables, and proteins.',
          ),
          _buildBulletItem(
            'Staying hydrated and getting enough sleep (7–8 hours).',
          ),
          _buildBulletItem(
            'Regular exercise to boost immunity and reduce stress.',
          ),

          const SizedBox(height: 24),

          // Strengths Header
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

          // Strengths 2x3 Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 6,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              mainAxisExtent: 48,
            ),
            itemBuilder: (context, index) {
              return BiomarkerChip(
                value: '0.05',
                label: 'HCV Antibody',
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

          const SizedBox(height: 24),

          // Weakness Header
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

          // Weakness 2x3 Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 6,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              mainAxisExtent: 48,
            ),
            itemBuilder: (context, index) {
              return BiomarkerChip(
                value: '0.05',
                label: 'HCV Antibody',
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
      ),
    );
  }

  Widget _buildBulletItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6, right: 8),
            width: 4,
            height: 4,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CenterVerticalGreenBeamPainter extends CustomPainter {
  const CenterVerticalGreenBeamPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;

    // Layer 1: Soft wide ambient green aura behind center
    final wideAuraPaint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 55)
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0x000F4D38),
          const Color(0xFF0F4D38).withValues(alpha: 0.55),
          const Color(0xFF0C3D2C).withValues(alpha: 0.40),
          const Color(0x000F4D38),
        ],
        stops: const [0.0, 0.22, 0.70, 1.0],
      ).createShader(Rect.fromLTWH(centerX - 90, 10, 180, 800));

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(centerX - 80, 15, 160, 780),
        const Radius.circular(80),
      ),
      wideAuraPaint,
    );

    // Layer 2: Radiant focused core beam
    final coreBeamPaint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 35)
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0x0000E599),
          const Color(0xFF00E599).withValues(alpha: 0.25),
          const Color(0xFF0F4D38).withValues(alpha: 0.35),
          const Color(0x000F4D38),
        ],
        stops: const [0.0, 0.25, 0.65, 1.0],
      ).createShader(Rect.fromLTWH(centerX - 50, 40, 100, 720));

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(centerX - 45, 40, 90, 700),
        const Radius.circular(45),
      ),
      coreBeamPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
