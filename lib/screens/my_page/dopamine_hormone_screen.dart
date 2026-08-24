import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/health_data_provider.dart';
import '../../widgets/glowing_horizon_arc.dart';
import '../../widgets/holographic_pedestal.dart';
import '../../widgets/organ_metrics_sidebar.dart';
import '../../widgets/radial_speedometer_gauge.dart';
import '../../widgets/segmented_pill_switch.dart';
import '../organ_detail_screen.dart';
import 'blood_health_overview_screen.dart';
import 'gene_to_health_screen.dart';
import 'genotype_wellness_screen.dart';
import 'slc6a4_heart_score_screen.dart';

class DopamineHormoneScreen extends StatefulWidget {
  final bool isStandalone;

  const DopamineHormoneScreen({super.key, this.isStandalone = true});

  @override
  State<DopamineHormoneScreen> createState() => _DopamineHormoneScreenState();
}

class _DopamineHormoneScreenState extends State<DopamineHormoneScreen>
    with SingleTickerProviderStateMixin {
  bool _isPhenotype = false;
  bool _isSidebarOpen = false;
  bool _isScoreDropdownOpen = false;
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthDataProvider>();

    final content = SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.isStandalone) ...[
              const SizedBox(height: 12),
              // Top Bar (Back, Dynamic "Phenotype" / "Genotype" Title, Clean Cyborg Icon)
              _buildTopBar(context),
            ],

            const SizedBox(height: 16),

            // Genotype / Phenotype Switch Pill
            Center(
              child: SegmentedPillSwitch(
                isPhenotype: _isPhenotype,
                onModeChanged: (val) {
                  setState(() => _isPhenotype = val);
                },
              ),
            ),
            const SizedBox(height: 18),

            // Header Title matching Screenshot with Interactive Dropdown Arrow (Auto-scaled with FittedBox)
            Center(
              child: GestureDetector(
                onTap: () {
                  setState(() => _isScoreDropdownOpen = !_isScoreDropdownOpen);
                },
                behavior: HitTestBehavior.opaque,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Hormone Regulation Score',
                          style: GoogleFonts.orbitron(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        AnimatedRotation(
                          turns: _isScoreDropdownOpen ? 0.5 : 0.0,
                          duration: const Duration(milliseconds: 250),
                          child: Image.asset(
                            AppAssets.dropDownArrow,
                            width: 28,
                            height: 28,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) => Icon(
                              _isScoreDropdownOpen
                                  ? Icons.arrow_drop_up
                                  : Icons.arrow_drop_down,
                              color: Colors.white,
                              size: 26,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Dropdown Options Popup (when arrow is clicked)
            if (_isScoreDropdownOpen) ...[
              const SizedBox(height: 14),
              _buildDropdownOptions(),
            ],
            const SizedBox(height: 16),

            // 3D DNA Holographic Stage with Floating Tags (Dopamine, Cortisol, Serotonin, Melatonin, DAT1)
            _buildDnaHologramStage(),

            const SizedBox(height: 28),

            // Dopamine Score Header (Screenshot 2)
            Center(
              child: Text(
                'Dopamine Score',
                style: GoogleFonts.orbitron(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Radial Speedometer Gauge (76% Neon Green)
            Center(
              child: RadialSpeedometerGauge(
                value: 76,
                maxValue: 100,
                size: 260,
                activeColor: AppColors.neonGreen,
                glowColor: AppColors.neonGreen.withValues(alpha: 0.45),
              ),
            ),

            // Glowing Horizon Arc (Full Green matching Dopamine Score Meter)
            Transform.translate(
              offset: const Offset(0, -16),
              child: const GlowingHorizonArc(
                height: 28,
                leftColor: Color(0xFF00E599),
                centerColor: Color(0xFF00FF88),
                rightColor: Color(0xFF00E599),
              ),
            ),
            const SizedBox(height: 16),

            // RANGES Section matching Screenshot 2 (2-Column Grid)
            _buildRangesSection(),

            const SizedBox(height: 32),

            // Dopamine (Motivation & Focus Hormone) Score Card (Screenshot 3)
            _buildDopamineScoreCard(),

            const SizedBox(height: 24),

            // ABOUT Dopamine (Motivation & Focus Hormone) Card (Screenshot 4)
            _buildAboutDopamineCard(),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );

    final cornerFlashGreenGlow = Positioned(
      bottom: -50,
      left: -50,
      width: 320,
      height: 320,
      child: IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: const Alignment(-0.85, 0.85),
              radius: 0.95,
              colors: [
                const Color(0xFF00FF66).withValues(alpha: 0.85),
                const Color(0xFF00E599).withValues(alpha: 0.55),
                const Color(0xFF00A86B).withValues(alpha: 0.28),
                const Color(0xFF143B1A).withValues(alpha: 0.10),
                Colors.transparent,
              ],
              stops: const [0.0, 0.28, 0.52, 0.75, 1.0],
            ),
          ),
        ),
      ),
    );

    if (!widget.isStandalone) {
      return Stack(children: [cornerFlashGreenGlow, content]);
    }

    return Scaffold(
      backgroundColor: const Color(0xFF030704),
      body: Stack(
        children: [
          // 1. Extreme Bottom Left Corner Flash Green Glow
          cornerFlashGreenGlow,

          // Scrollable Main Content
          SafeArea(child: content),

          // Outside Tap Barrier: Dismisses sidebar when touching anywhere outside
          if (_isSidebarOpen)
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => _isSidebarOpen = false),
                child: Container(color: Colors.black.withValues(alpha: 0.4)),
              ),
            ),

          // Floating Organ Metrics Sidebar on the right
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            top: MediaQuery.of(context).padding.top + 55,
            bottom: 24,
            right: _isSidebarOpen ? 0 : -225,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 250),
              opacity: _isSidebarOpen ? 1.0 : 0.0,
              child: OrganMetricsSidebar(
                selectedOrgan: provider.selectedOrgan,
                selectedHormoneOption: HormoneOption.dopamine,
                isExpanded: true,
                organDataMap: provider.organDataMap,
                onOrganSelected: (organ) {
                  setState(() => _isSidebarOpen = false);
                  provider.selectOrgan(organ);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrganDetailScreen(initialOrgan: organ),
                    ),
                  );
                },
                onHormoneOptionSelected: (option) {
                  setState(() => _isSidebarOpen = false);
                  switch (option) {
                    case HormoneOption.slc6a4Heart:
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const Slc6a4HeartScoreScreen(),
                        ),
                      );
                      break;
                    case HormoneOption.dopamine:
                      // Already on Dopamine Hormone screen
                      break;
                    case HormoneOption.geneToHealth:
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const GeneToHealthScreen(),
                        ),
                      );
                      break;
                    case HormoneOption.genotypeWellness:
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const GenotypeWellnessScreen(),
                        ),
                      );
                      break;
                  }
                },
                onToggleExpand: () {
                  setState(() => _isSidebarOpen = !_isSidebarOpen);
                },
                onBloodMetricsTap: () {
                  setState(() => _isSidebarOpen = false);
                  Navigator.pushReplacement(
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

  // --- Top Bar matching OrganDetailScreen and BloodHealthOverviewScreen ---
  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
        ),
        Text(
          _isPhenotype ? 'Phenotype' : 'Genotype',
          style: GoogleFonts.orbitron(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 1.0,
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() => _isSidebarOpen = !_isSidebarOpen);
          },
          behavior: HitTestBehavior.opaque,
          child: SizedBox(
            width: 56,
            height: 56,
            child: Center(
              child: Image.asset(
                AppAssets.sideIconnew,
                width: 56,
                height: 56,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.accessibility_new_rounded,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --- 3D Holographic DNA / Hormone Stage with visible vertical gap above the pedestal disc ---
  Widget _buildDnaHologramStage() {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        final floatOffset = 7.0 * _floatController.value;
        const double stageHeight = 390.0;

        return SizedBox(
          height: stageHeight,
          width: double.infinity,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // 1. Glowing blueRectangle image in the gap between pedestal and DNA model (behind pedestal)
              Positioned(
                bottom: 45,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(
                    AppAssets.blueRectangle,
                    width: 240,
                    height: 200,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox.shrink(),
                  ),
                ),
              ),

              // 2. Holographic Pedestal Disc at bottom
              const Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: HolographicPedestal(
                    width: 270,
                    height: 110,
                    primaryColor: Color(0xFF00D2FF),
                  ),
                ),
              ),

              // 3. 3D DNA Helix Image floating with visible gap above pedestal
              Positioned(
                top: 15 + floatOffset,
                bottom: 80,
                left: 30,
                right: 30,
                child: Center(
                  child: Image.asset(
                    AppAssets.layer,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        Image.asset(AppAssets.dna, fit: BoxFit.contain),
                  ),
                ),
              ),

              // 4. Floating Callout Tag: Dopamine (Left Mid-Upper)
              Positioned(
                top: 130 + floatOffset,
                left: 0,
                child: _buildCalloutTag(text: 'Dopamine', pointsRight: true),
              ),

              // 5. Floating Callout Tag: Cortisol (Left Lower)
              Positioned(
                top: 200 + floatOffset,
                left: 10,
                child: _buildCalloutTag(text: 'Cortisol', pointsRight: true),
              ),

              // 6. Floating Callout Tag: Serotonin (Right Mid)
              Positioned(
                top: 175 + floatOffset,
                right: 0,
                child: _buildCalloutTag(text: 'Serotonin', pointsRight: false),
              ),

              // 7. Small Subtle Tag: Melatonin (Right Top)
              Positioned(
                top: 75 + floatOffset,
                right: 48,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColors.neonGreen.withValues(alpha: 0.7),
                      width: 1.0,
                    ),
                  ),
                  child: Text(
                    'Melatonin',
                    style: GoogleFonts.inter(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              // 8. Small Subtle Tag: OXTR (Center Lower)
              Positioned(
                bottom: 80 + floatOffset,
                left: 80,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColors.neonGreen.withValues(alpha: 0.7),
                      width: 1.0,
                    ),
                  ),
                  child: Text(
                    'OXTR',
                    style: GoogleFonts.inter(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Floating Callout Tag with pointer dot (Transparent Background + Green Border & Dots)
  Widget _buildCalloutTag({required String text, required bool pointsRight}) {
    final boxWidget = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.neonGreen, width: 1.2),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );

    final dotWidget = Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.neonGreen.withValues(alpha: 0.15),
          ),
        ),
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.neonGreen.withValues(alpha: 0.35),
          ),
        ),
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.neonGreen,
            boxShadow: [
              BoxShadow(
                color: AppColors.neonGreen.withValues(alpha: 0.85),
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
      ],
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: pointsRight
          ? [
              boxWidget,
              Container(width: 4, height: 1.2, color: AppColors.neonGreen),
              dotWidget,
            ]
          : [
              dotWidget,
              Container(width: 4, height: 1.2, color: AppColors.neonGreen),
              boxWidget,
            ],
    );
  }

  // --- RANGES Section matching Screenshot 2 (2-Column Grid) ---
  Widget _buildRangesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'RANGES',
          style: GoogleFonts.orbitron(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 18),

        // Grid: High (left) & Moderate (right)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. High (80% – 100%)
            Expanded(
              child: _buildRangeCardItem(
                color: const Color(0xFF22C55E),
                title: 'High (80% – 100%)',
                description:
                    'You may naturally feel more motivated, focused, and reward-driven.',
              ),
            ),
            const SizedBox(width: 16),
            // 2. Moderate (50% – 79%)
            Expanded(
              child: _buildRangeCardItem(
                color: const Color(0xFFEAB308),
                title: 'Moderate (50% – 79%)',
                description:
                    'You may benefit from lifestyle habits that help boost and stabilize dopamine levels.',
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        // Row 2: Low (Below 50%)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildRangeCardItem(
                color: const Color(0xFFF97316),
                title: 'Low (Below 50%)',
                description:
                    'You may be prone to low motivation or mood dips; consistent routines and dopamine-supportive habits can help maintain balance.',
              ),
            ),
            const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ],
    );
  }

  Widget _buildRangeCardItem({
    required Color color,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 2),
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.5),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w400,
                  color: Colors.white60,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- Dopamine (Motivation & Focus Hormone) Score Card (Screenshot 3) ---
  Widget _buildDopamineScoreCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0C1622).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1E354D), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dopamine',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '(Motivation & Focus Hormone)',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                'Genotype Score: ',
                style: GoogleFonts.inter(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              Text(
                '76%',
                style: GoogleFonts.orbitron(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFFFC700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Your dopamine genotype score of 76% indicates a moderately strong ability to produce and regulate dopamine, the neurotransmitter responsible for motivation, focus, and feelings of reward.',
            style: GoogleFonts.inter(
              fontSize: 12.5,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF8FA0B5),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'A score in this range suggests that while your dopamine system generally supports good drive and mental clarity, you may occasionally experience dips in motivation or focus during prolonged stress or mental fatigue.',
            style: GoogleFonts.inter(
              fontSize: 12.5,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF8FA0B5),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Supporting your dopamine levels through balanced nutrition, regular physical activity, good sleep, and engaging in rewarding activities can help you maintain consistent energy and focus throughout the day.',
            style: GoogleFonts.inter(
              fontSize: 12.5,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF8FA0B5),
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  // --- ABOUT Dopamine (Motivation & Focus Hormone) Section (Transparent with Glowing Underline) ---
  Widget _buildAboutDopamineCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: GoogleFonts.inter(
              fontSize: 16.5,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.2,
            ),
            children: [
              const TextSpan(text: 'ABOUT Dopamine '),
              TextSpan(
                text: '(Motivation & Focus Hormone)',
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: Colors.white70,
                  letterSpacing: 0.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Glowing Cyan-to-dark Underline matching screenshot
        Container(
          width: double.infinity,
          height: 2.0,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              stops: [0.0, 0.45, 0.75, 1.0],
              colors: [
                Color(0xFF00E5FF),
                Color(0xFF00E5FF),
                Color(0xFF0A586B),
                Colors.transparent,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00E5FF).withValues(alpha: 0.55),
                blurRadius: 6,
                offset: const Offset(0, 1),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        Text(
          'Dopamine influences motivation, focus, pleasure, learning, and mood regulation.',
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Colors.white,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "If you'd like, here are a few style variations depending on the tone:",
          style: GoogleFonts.inter(
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            color: Colors.white70,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 14),

        // 1. Casual
        _buildToneVariation(
          tone: 'Casual:',
          description:
              'Helps you stay motivated, focused, and feel good after achieving goals.',
          toneColor: Colors.white,
        ),
        const SizedBox(height: 12),

        // 2. Scientific
        _buildToneVariation(
          tone: 'Scientific:',
          description:
              'A neurotransmitter essential for motivation, attention, reward processing, and emotional balance.',
          toneColor: Colors.white,
        ),
        const SizedBox(height: 12),

        // 3. Wellness-focused
        _buildToneVariation(
          tone: 'Wellness-focused:',
          description:
              'Drives motivation, focus, positivity, and the satisfaction of achieving goals.',
          toneColor: Colors.white,
        ),
      ],
    );
  }

  Widget _buildToneVariation({
    required String tone,
    required String description,
    required Color toneColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tone,
          style: GoogleFonts.inter(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: toneColor,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          description,
          style: GoogleFonts.inter(
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            color: Colors.white70,
            height: 1.35,
          ),
        ),
      ],
    );
  }

  // --- Dropdown Options Popup matching User Screenshot ---
  Widget _buildDropdownOptions() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0C141D),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF5D2E7F).withValues(alpha: 0.85),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5D2E7F).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Hormone Regulation Score (Current Active Page)
          InkWell(
            onTap: () {
              setState(() => _isScoreDropdownOpen = false);
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFF0F232B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF1B6B7C), width: 1.2),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B3D48),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Image.asset(
                        AppAssets.whiteMolecular,
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.bubble_chart,
                              color: Colors.white,
                              size: 24,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hormone Regulation Score',
                          style: GoogleFonts.inter(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          "Your body's genetic tendency for hormone balance.",
                          style: GoogleFonts.inter(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF8FA0B5),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),

          // 2. Overall Wellness Profile (Navigates to GenotypeWellnessScreen)
          InkWell(
            onTap: () {
              setState(() => _isScoreDropdownOpen = false);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const GenotypeWellnessScreen(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFF141E28),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF222C36),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Image.asset(
                        AppAssets.whiteHeart,
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.monitor_heart_outlined,
                              color: Colors.white,
                              size: 24,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Overall Wellness Profile',
                          style: GoogleFonts.inter(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Your genetic snapshot of overall health.',
                          style: GoogleFonts.inter(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF8FA0B5),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
