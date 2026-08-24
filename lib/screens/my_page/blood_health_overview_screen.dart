import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/health_data_provider.dart';
import '../../widgets/holographic_pedestal.dart';
import '../../widgets/organ_metrics_sidebar.dart';
import '../../widgets/radial_speedometer_gauge.dart';
import '../../widgets/segmented_pill_switch.dart';
import '../organ_detail_screen.dart';
import 'dopamine_hormone_screen.dart';
import 'gene_to_health_screen.dart';
import 'genotype_wellness_screen.dart';
import 'slc6a4_heart_score_screen.dart';

class BloodHealthOverviewScreen extends StatefulWidget {
  final bool isStandalone;

  const BloodHealthOverviewScreen({super.key, this.isStandalone = true});

  @override
  State<BloodHealthOverviewScreen> createState() =>
      _BloodHealthOverviewScreenState();
}

class _BloodHealthOverviewScreenState extends State<BloodHealthOverviewScreen>
    with SingleTickerProviderStateMixin {
  bool _isPhenotype = true;
  bool _isSidebarOpen = false;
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
              // Top Bar (Back, Dynamic "Phenotype" / "Genotype" Title, Cyborg Icon)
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
            const SizedBox(height: 14),

            // 3D Holographic Blood Cells Stage with clear vertical gap above pedestal & white cells
            _buildHolographicBloodStage(),

            const SizedBox(height: 24),

            // Twin Wave Cards: Blood Sugar & Blood Pressure matching Image 2
            _buildTwinWaveCards(),

            const SizedBox(height: 32),

            // Overall Blood Quality Title & Speedometer Gauge (73% GREEN)
            Center(
              child: Column(
                children: [
                  Text(
                    'Overall Blood Quality',
                    style: GoogleFonts.orbitron(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 14),
                  RadialSpeedometerGauge(
                    value: 73,
                    maxValue: 100,
                    size: 260,
                    activeColor: AppColors.neonGreen,
                    glowColor: AppColors.neonGreen.withValues(alpha: 0.45),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // RANGES Section matching Image 3
            _buildRangesSection(),

            const SizedBox(height: 32),

            // Blood Health Overview Detailed Metrics Table matching Image 4
            _buildBloodHealthOverviewTable(),

            const SizedBox(height: 32),

            // Our Recommendations Section matching Image 5
            _buildRecommendationsSection(),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );

    if (!widget.isStandalone) {
      return content;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Top Ambient Cyan Glow
          Positioned(
            top: -100,
            left: -60,
            right: -60,
            height: 600,
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.6),
                  radius: 0.85,
                  colors: [
                    const Color(0xFF00D2FF).withValues(alpha: 0.26),
                    const Color(0xFF0055AA).withValues(alpha: 0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // 2. Mid Ambient Light Flare
          Positioned(
            top: 380,
            left: -80,
            right: -80,
            height: 500,
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, 0),
                  radius: 0.8,
                  colors: [
                    const Color(0xFF00D2FF).withValues(alpha: 0.14),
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
            height: 550,
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, 0.7),
                  radius: 0.85,
                  colors: [
                    const Color(0xFF00D2FF).withValues(alpha: 0.16),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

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
                selectedOrgan: null,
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
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DopamineHormoneScreen(),
                        ),
                      );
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
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Top Bar matching OrganDetailScreen ---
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

  // --- 3D Holographic Blood Stage with prominent GAP above the disc plate ---
  Widget _buildHolographicBloodStage() {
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
              // 1. Glowing redRectangle image in the gap between pedestal and blood cells (behind pedestal)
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

              // 2. Holographic glowing blue circular disc plate at bottom
              const Positioned(
                bottom: 0,
                child: HolographicPedestal(
                  width: 300,
                  height: 110,
                  primaryColor: Color(0xFF00D2FF),
                  secondaryColor: Color(0xFF0055FF),
                ),
              ),

              // 3. 3D Floating Red Blood Cells Group (Elevated with visible GAP above disc)
              Positioned(
                bottom: 105 + floatOffset,
                child: SizedBox(
                  width: 280,
                  height: 200,
                  child: Image.asset(
                    AppAssets.bloodCells,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.bloodtype_rounded,
                      size: 110,
                      color: AppColors.alertRed,
                    ),
                  ),
                ),
              ),

              // 4. White Blood Cells (whitecell.png) distributed around cluster
              // (a) Top-Center White Blood Cell
              Positioned(
                top: 24 + floatOffset,
                left: 120,
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: Image.asset(AppAssets.whiteCell, fit: BoxFit.contain),
                ),
              ),

              // (b) Mid-Left Small White Blood Cell
              Positioned(
                top: 80 + floatOffset,
                left: 92,
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Image.asset(AppAssets.whiteCell, fit: BoxFit.contain),
                ),
              ),

              // (c) Center Small White Blood Cell
              Positioned(
                top: 90 + floatOffset,
                left: 172,
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: Image.asset(AppAssets.whiteCell, fit: BoxFit.contain),
                ),
              ),

              // (d) Mid-Right Medium White Blood Cell
              Positioned(
                top: 102 + floatOffset,
                right: 56,
                child: SizedBox(
                  width: 70,
                  height: 70,
                  child: Image.asset(AppAssets.whiteCell, fit: BoxFit.contain),
                ),
              ),

              // (e) Bottom-Right Large White Blood Cell (Target of WBC count callout)
              Positioned(
                top: 150 + floatOffset,
                right: 76,
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: Image.asset(AppAssets.whiteCell, fit: BoxFit.contain),
                ),
              ),

              // 5. Floating Callout Tag: White Blood Cell (WBC) Count (Top Left)
              Positioned(top: 12, left: 0, child: _buildWbcCallout()),

              // 6. Floating Callout Tag: Blood Oxygen Saturation (SpO2) (Top Right)
              Positioned(top: 16, right: 0, child: _buildOxygenCallout()),

              // 7. Floating Callout Tag: Red Blood Cell (RBC) Count (Center Bottom)
              Positioned(bottom: 135, left: 78, child: _buildRbcCallout()),
            ],
          ),
        );
      },
    );
  }

  // --- Callout 1: Red Blood Cell (RBC) Count ---
  Widget _buildRbcCallout() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.85),
              width: 1.0,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Red Blood Cell (RBC)',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              Text(
                'Count',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '4.8',
                    style: GoogleFonts.orbitron(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'million/µL',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        _buildPointerDot(pointsRight: true),
      ],
    );
  }

  // --- Callout 2: Blood Oxygen Saturation (SpO2) ---
  Widget _buildOxygenCallout() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildPointerDot(pointsRight: false),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.85),
              width: 1.0,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Blood Oxygen',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              Text(
                'Saturation (SpO2)',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '98%',
                style: GoogleFonts.orbitron(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- Callout 3: White Blood Cell (WBC) Count ---
  Widget _buildWbcCallout() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.85),
              width: 1.0,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'White Blood Cell',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              Text(
                '(WBC) Count',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '6,500',
                    style: GoogleFonts.orbitron(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '/µL',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        _buildPointerDot(pointsRight: true),
      ],
    );
  }

  // --- Pointer Line + Glowing Hotspot Dot matching Figma ---
  Widget _buildPointerDot({required bool pointsRight}) {
    final dotWidget = Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.12),
          ),
        ),
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.25),
          ),
        ),
        Container(
          width: 7,
          height: 7,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(color: Colors.white, blurRadius: 6, spreadRadius: 1),
            ],
          ),
        ),
      ],
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: pointsRight
          ? [Container(width: 2, height: 1.2, color: Colors.white70), dotWidget]
          : [
              dotWidget,
              Container(width: 2, height: 1.2, color: Colors.white70),
            ],
    );
  }

  // --- Twin Wave Cards matching Image 2 ---
  Widget _buildTwinWaveCards() {
    return Row(
      children: [
        // 1. Blood Sugar Card (Amber / Warm Gold)
        Expanded(child: _buildBloodSugarCard()),
        const SizedBox(width: 12),
        // 2. Blood Pressure Card (Teal / Cool Cyan)
        Expanded(child: _buildBloodPressureCard()),
      ],
    );
  }

  // Blood Sugar Card matching exact Figma design
  Widget _buildBloodSugarCard() {
    const waveColor = Color(0xFFF59E0B);
    const borderColor = Color(0xFF5A3E15);

    return Container(
      height: 190,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF221606), Color(0xFF0C0904)],
        ),
        border: Border.all(color: borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: waveColor.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Wave graph at bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 76,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(19),
              ),
              child: CustomPaint(
                painter: _SugarWavePainter(
                  primaryColor: waveColor,
                  fillColor: waveColor,
                ),
              ),
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top: IV Drip Icon Badge + Blood Sugar Title
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF33200D),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.asset(
                        AppAssets.sugar,
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(width: 10),
                    //Expanded(
                    //   child: Text(
                    //     'Blood Sugar',
                    //     style: GoogleFonts.inter(
                    //       fontSize: 13.5,
                    //       fontWeight: FontWeight.w600,
                    //       color: const Color(0xFFF1E5D8),
                    //     ),
                    //     maxLines: 1,
                    //     overflow: TextOverflow.ellipsis,
                    //   ),
                    // ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Blood',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              height: 1.15,
                            ),
                          ),
                          Text(
                            'Sugar',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              height: 1.15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // const Spacer(),

                // Number: 80 mg / dL (Clean Sans font matching Figma)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '80',
                      style: GoogleFonts.inter(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'mg / dL',
                      style: GoogleFonts.inter(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w400,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // Status Badge ("Normal")
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3.5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF33200D),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xFF8C531B),
                      width: 1.0,
                    ),
                  ),
                  child: Text(
                    'Normal',
                    style: GoogleFonts.inter(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFF59E0B),
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Blood Pressure Card matching exact Figma design
  Widget _buildBloodPressureCard() {
    const waveColor = Color(0xFF2DD4BF);
    const borderColor = Color(0xFF13454E);

    return Container(
      height: 190,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF072127), Color(0xFF020E12)],
        ),
        border: Border.all(color: borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: waveColor.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Wave graph at bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 76,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(19),
              ),
              child: CustomPaint(
                painter: _PressureWavePainter(
                  primaryColor: waveColor,
                  fillColor: waveColor,
                ),
              ),
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top: BP Droplet Icon Badge + Stacked Blood Pressure Title
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0B2C33),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.asset(
                        AppAssets.pressure,
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Blood',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              height: 1.15,
                            ),
                          ),
                          Text(
                            'Pressure',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              height: 1.15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // const Spacer(),

                // Number: 102 / 72 mmHg (Clean Sans font with FittedBox)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '102',
                      style: GoogleFonts.inter(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '/ 72 mmHg',
                          style: GoogleFonts.inter(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w400,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // Status Badge ("Normal")
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3.5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B2C33),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xFF165D6A),
                      width: 1.0,
                    ),
                  ),
                  child: Text(
                    'Normal',
                    style: GoogleFonts.inter(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF2DD4BF),
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- RANGES Section matching Image 3 ---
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

        // Grid matching Image 3: High (left) & Moderate (right)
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

  // --- Blood Health Overview Detailed Metrics Table matching Image 4 ---
  Widget _buildBloodHealthOverviewTable() {
    const int metricFlex = 30;
    const int valueFlex = 25;
    const int rangeFlex = 25;
    const int statusFlex = 20;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0C1622).withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1E354D), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 16, 14, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Blood Health Overview',
                  style: GoogleFonts.orbitron(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.6,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'A detailed look at key blood metrics influencing your energy, immunity, and overall well-being.',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF8FA0B5),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Top divider
          const Divider(color: Color(0xFF1A2B3D), height: 1, thickness: 1),

          // Table Header (Synchronized Flex Ratios with FittedBox to prevent clipping)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            child: Row(
              children: [
                Expanded(
                  flex: metricFlex,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'METRICS',
                      style: GoogleFonts.orbitron(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.3,
                      ),
                      maxLines: 1,
                    ),
                  ),
                ),
                Expanded(
                  flex: valueFlex,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 2),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'VALUES',
                        style: GoogleFonts.orbitron(
                          fontSize: 8.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.3,
                        ),
                        maxLines: 1,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: rangeFlex,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 2),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'HEALTHY RANGE',
                        style: GoogleFonts.orbitron(
                          fontSize: 8.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.2,
                        ),
                        maxLines: 1,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: statusFlex,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        'STATUS',
                        style: GoogleFonts.orbitron(
                          fontSize: 8.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.3,
                        ),
                        maxLines: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom header divider
          const Divider(color: Color(0xFF1A2B3D), height: 1, thickness: 1),

          // Table Rows with exact aligned flex ratios
          _buildDetailTableRow(
            metricFlex: metricFlex,
            valueFlex: valueFlex,
            rangeFlex: rangeFlex,
            statusFlex: statusFlex,
            metric: 'Hemoglobin (Hb)',
            subtext:
                'Hemoglobin is a protein in red blood cells that carries oxygen throughout your body.',
            value: '14.5 g/dL',
            range: '13.5 - 17.5 g/dL',
            status: 'Optimal',
            statusColor: const Color(0xFF22C55E),
          ),
          _buildTableDivider(),
          _buildDetailTableRow(
            metricFlex: metricFlex,
            valueFlex: valueFlex,
            rangeFlex: rangeFlex,
            statusFlex: statusFlex,
            metric: 'Glucose (Fasting)',
            subtext:
                'Blood sugar levels affect metabolism and energy. Well-regulated glucose helps prevent fatigue.',
            value: '88 mg/dL',
            range: '70 - 99 mg/dL',
            status: 'Optimal',
            statusColor: const Color(0xFF22C55E),
          ),
          _buildTableDivider(),
          _buildDetailTableRow(
            metricFlex: metricFlex,
            valueFlex: valueFlex,
            rangeFlex: rangeFlex,
            statusFlex: statusFlex,
            metric: 'Platelet Count',
            subtext:
                'Platelets are essential for blood clotting and wound healing. Balanced levels prevent excessive bleeding or clotting issues.',
            value: '250,000/µL',
            range: '150,000-450,000/µL',
            status: 'Optimal',
            statusColor: const Color(0xFF22C55E),
          ),
          _buildTableDivider(),
          _buildDetailTableRow(
            metricFlex: metricFlex,
            valueFlex: valueFlex,
            rangeFlex: rangeFlex,
            statusFlex: statusFlex,
            metric: 'WBC Count',
            subtext:
                'WBCs are the body’s defense system, fighting infections and inflammation. A strong count ensures a resilient immune response.',
            value: '5,500/µL',
            range: '4,500-11,000/µL',
            status: 'Moderate',
            statusColor: const Color(0xFFEAB308),
          ),
          _buildTableDivider(),
          _buildDetailTableRow(
            metricFlex: metricFlex,
            valueFlex: valueFlex,
            rangeFlex: rangeFlex,
            statusFlex: statusFlex,
            metric: 'LDL Cholesterol',
            subtext:
                '"Bad" cholesterol can build up in arteries, increasing heart disease risk. Maintaining healthy levels is key for cardiovascular health.',
            value: '50 mg/dL',
            range: '<100 mg/dL',
            status: 'Moderate',
            statusColor: const Color(0xFFEAB308),
          ),
          _buildTableDivider(),
          _buildDetailTableRow(
            metricFlex: metricFlex,
            valueFlex: valueFlex,
            rangeFlex: rangeFlex,
            statusFlex: statusFlex,
            metric: 'Triglycerides',
            subtext:
                'These fats store unused calories for energy. Normal levels indicate good heart and metabolic health.',
            value: '20 mg/dL',
            range: '<150 mg/dL',
            status: 'Low',
            statusColor: const Color(0xFFEF4444),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildDetailTableRow({
    required int metricFlex,
    required int valueFlex,
    required int rangeFlex,
    required int statusFlex,
    required String metric,
    required String subtext,
    required String value,
    required String range,
    required String status,
    required Color statusColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1. Metric + Subtext
          Expanded(
            flex: metricFlex,
            child: Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    metric,
                    style: GoogleFonts.inter(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtext,
                    style: GoogleFonts.inter(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF7C90A6),
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Value (Uses FittedBox to guarantee complete text visibility without ellipsis)
          Expanded(
            flex: valueFlex,
            child: Padding(
              padding: const EdgeInsets.only(right: 2),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  value,
                  style: GoogleFonts.inter(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                ),
              ),
            ),
          ),

          // 3. Healthy Range (Uses FittedBox to guarantee complete text visibility)
          Expanded(
            flex: rangeFlex,
            child: Padding(
              padding: const EdgeInsets.only(right: 2),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  range,
                  style: GoogleFonts.inter(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF8E9EAF),
                    height: 1.2,
                  ),
                  maxLines: 1,
                ),
              ),
            ),
          ),

          // 4. Status Pill (SAME EXACT SIZE BOX FOR ALL STATUSES: 58 x 22)
          Expanded(
            flex: statusFlex,
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: 58,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: statusColor, width: 1.2),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.inter(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w700,
                    color: statusColor,
                  ),
                  maxLines: 1,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableDivider() {
    return const Divider(color: Color(0xFF1A2B3D), height: 1, thickness: 1);
  }

  // --- Our Recommendations Section matching Image 5 ---
  Widget _buildRecommendationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title with cyan underline accent
        Text(
          'Our Recommendations',
          style: GoogleFonts.orbitron(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 8),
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
                color: const Color(0xFF00E5FF).withValues(alpha: 0.5),
                blurRadius: 6,
                offset: const Offset(0, 1),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // 1. Oxygen & Circulation
        Text(
          'Oxygen & Circulation',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        _buildBulletRecommendation(
          boldPrefix: '• Hemoglobin & RBC (Normal): ',
          text:
              'Eat iron-rich foods like spinach and lean meats, and stay hydrated.',
        ),
        const SizedBox(height: 16),

        // 2. Cardiovascular Health
        Text(
          'Cardiovascular Health',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        _buildBulletRecommendation(
          boldPrefix: '• LDL Cholesterol (Slightly Elevated): ',
          text:
              'Reduce fried foods, increase omega-3 fatty acids from fish or flaxseed, and maintain regular physical activity.',
        ),
        const SizedBox(height: 16),

        // 3. Immunity & Recovery
        Text(
          'Immunity & Recovery',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        _buildBulletRecommendation(
          boldPrefix: '• WBC Count (Optimal): ',
          text:
              'Support immune system with vitamin C, zinc, adequate sleep, and stress management.',
        ),
      ],
    );
  }

  Widget _buildBulletRecommendation({
    required String boldPrefix,
    required String text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0),
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Colors.white70,
            height: 1.4,
          ),
          children: [
            TextSpan(
              text: boldPrefix,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            TextSpan(text: text),
          ],
        ),
      ),
    );
  }
}

// Custom Sugar Wave Painter matching Figma Image (Single prominent central peak)
class _SugarWavePainter extends CustomPainter {
  final Color primaryColor;
  final Color fillColor;

  const _SugarWavePainter({
    required this.primaryColor,
    required this.fillColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          fillColor.withValues(alpha: 0.42),
          fillColor.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.68);
    path.cubicTo(
      size.width * 0.15,
      size.height * 0.78,
      size.width * 0.32,
      size.height * 0.72,
      size.width * 0.44,
      size.height * 0.35,
    );
    path.cubicTo(
      size.width * 0.54,
      size.height * 0.06,
      size.width * 0.68,
      size.height * 0.08,
      size.width * 0.78,
      size.height * 0.58,
    );
    path.cubicTo(
      size.width * 0.86,
      size.height * 0.75,
      size.width * 0.94,
      size.height * 0.65,
      size.width,
      size.height * 0.58,
    );

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _SugarWavePainter oldDelegate) =>
      primaryColor != oldDelegate.primaryColor ||
      fillColor != oldDelegate.fillColor;
}

// Custom Pressure Wave Painter matching Figma Image (Two smooth flowing peaks)
class _PressureWavePainter extends CustomPainter {
  final Color primaryColor;
  final Color fillColor;

  const _PressureWavePainter({
    required this.primaryColor,
    required this.fillColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          fillColor.withValues(alpha: 0.42),
          fillColor.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.58);
    path.cubicTo(
      size.width * 0.12,
      size.height * 0.72,
      size.width * 0.20,
      size.height * 0.52,
      size.width * 0.32,
      size.height * 0.38,
    );
    path.cubicTo(
      size.width * 0.42,
      size.height * 0.28,
      size.width * 0.48,
      size.height * 0.48,
      size.width * 0.58,
      size.height * 0.45,
    );
    path.cubicTo(
      size.width * 0.68,
      size.height * 0.40,
      size.width * 0.76,
      size.height * 0.15,
      size.width * 0.88,
      size.height * 0.22,
    );
    path.cubicTo(
      size.width * 0.94,
      size.height * 0.28,
      size.width * 0.98,
      size.height * 0.44,
      size.width,
      size.height * 0.48,
    );

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _PressureWavePainter oldDelegate) =>
      primaryColor != oldDelegate.primaryColor ||
      fillColor != oldDelegate.fillColor;
}
