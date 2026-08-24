import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/health_data_provider.dart';
import '../../widgets/organ_metrics_sidebar.dart';
import '../../widgets/radial_speedometer_gauge.dart';
import '../../widgets/segmented_pill_switch.dart';
import '../organ_detail_screen.dart';
import 'blood_health_overview_screen.dart';
import 'dopamine_hormone_screen.dart';
import 'gene_to_health_screen.dart';
import 'slc6a4_heart_score_screen.dart';

class GenotypeWellnessScreen extends StatefulWidget {
  final bool isStandalone;

  const GenotypeWellnessScreen({super.key, this.isStandalone = true});

  @override
  State<GenotypeWellnessScreen> createState() => _GenotypeWellnessScreenState();
}

class _GenotypeWellnessScreenState extends State<GenotypeWellnessScreen> {
  bool _isPhenotype = false;
  bool _isSidebarOpen = false;
  bool _isScoreDropdownOpen = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthDataProvider>();

    final content = SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.isStandalone) ...[
            const SizedBox(height: 12),
            _buildTopBar(context),
            const SizedBox(height: 16),
          ],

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

          // Screen Title with Interactive Dropdown Arrow (Auto-scaled with FittedBox)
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
                        'Overall Wellness Score',
                        style: GoogleFonts.orbitron(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.6,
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

          // Speedometer Gauge (73.34% - Green)
          Center(
            child: RadialSpeedometerGauge(
              value: 73.34,
              maxValue: 100,
              size: 260,
              activeColor: AppColors.neonGreen,
              glowColor: AppColors.neonGreen.withValues(alpha: 0.45),
            ),
          ),
          const SizedBox(height: 28),

          // 1. RANGES Section (Image 1)
          _buildRangesSection(),
          const SizedBox(height: 28),

          // 2. Genetic Strengths Card (Image 2)
          _buildGeneticStrengthsCard(),
          const SizedBox(height: 28),

          // 3. Personalized Wellness Suggestions Card (Image 3)
          _buildWellnessSuggestionsCard(),
          const SizedBox(height: 28),

          // 4. Recommendations with glowing cyan underline (Image 3)
          _buildRecommendationsSection(),
          const SizedBox(height: 48),
        ],
      ),
    );

    if (!widget.isStandalone) {
      return content;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Top Ambient Cyan / Blue Glow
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
                    const Color(0xFF00D2FF).withValues(alpha: 0.24),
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
                    const Color(0xFF00D2FF).withValues(alpha: 0.12),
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
                    const Color(0xFF00D2FF).withValues(alpha: 0.15),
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
                selectedOrgan: provider.selectedOrgan,
                selectedHormoneOption: HormoneOption.genotypeWellness,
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
                      // Already on Genotype Wellness screen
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

  // --- Top Bar matching OrganDetailScreen and DopamineHormoneScreen ---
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

  // --- 1. RANGES Section matching Image 1 ---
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

  // --- 2. Genetic Strengths Card matching Image 2 ---
  Widget _buildGeneticStrengthsCard() {
    final traits = [
      {
        'name': 'Dopamine',
        'score': 60,
        'desc': 'Strong motivation, focus, and reward processing',
      },
      {
        'name': 'Serotonin',
        'score': 10,
        'desc': 'Good emotional balance and mood stability',
      },
      {
        'name': 'Cortisol',
        'score': 100,
        'desc': 'Well-regulated stress response and resilience',
      },
      {
        'name': 'Melatonin',
        'score': 100,
        'desc': 'Good natural support for sleep-wake cycle',
      },
      {
        'name': 'Oxytocin',
        'score': 25,
        'desc': 'Strong capacity for trust, bonding, and connection',
      },
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF09121B).withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF281F45).withValues(alpha: 0.8),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Genetic Strengths',
                style: GoogleFonts.orbitron(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.6,
                ),
              ),
              const Icon(Icons.more_vert, color: Color(0xFF7C8BA0), size: 20),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Highlighted areas where your genotype shows optimal performance',
            style: GoogleFonts.inter(
              fontSize: 11.5,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF8FA0B5),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 14),

          // Table Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Trait/Hormone',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF7C8BA0),
                ),
              ),
              Text(
                'Score',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF7C8BA0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(color: Color(0xFF18283C), height: 1, thickness: 1),

          // Rows
          ...traits.map((t) {
            final score = t['score'] as int;
            final name = t['name'] as String;
            final desc = t['desc'] as String;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Left: Name + Cyan Description
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: GoogleFonts.inter(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              desc,
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF00C8FF),
                                height: 1.25,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 14),

                      // Right: Score Text + Mini Progress Bar
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '$score%',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            width: 54,
                            height: 4,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A2B40),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: (score / 100.0).clamp(0.0, 1.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF00C8FF),
                                  borderRadius: BorderRadius.circular(2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFF00C8FF,
                                      ).withValues(alpha: 0.6),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(
                  color: Color(0xFF142436),
                  height: 1,
                  thickness: 1,
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  // --- 3. Personalized Wellness Suggestions Card matching Image 3 ---
  Widget _buildWellnessSuggestionsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF07212E),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF092837), Color(0xFF04141D)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF00C8FF).withValues(alpha: 0.6),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00C8FF).withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'Personalized Wellness\nSuggestions',
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.18,
            ),
          ),
          const SizedBox(height: 12),

          // Subtitle with yellow/gold score
          Row(
            children: [
              Text(
                'Overall Genotype Score: ',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              Text(
                '73.34%',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFF59E0B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Bullets
          _buildBulletItem(
            'Regular exercise to support dopamine and cortisol regulation.',
          ),
          const SizedBox(height: 8),
          _buildBulletItem(
            'Include protein and magnesium-rich foods for neurotransmitter support.',
          ),
          const SizedBox(height: 8),
          _buildBulletItem('Prioritize quality sleep for hormone balance.'),
        ],
      ),
    );
  }

  // --- 4. Recommendations Section with glowing cyan underline matching Image 3 ---
  Widget _buildRecommendationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Text(
          'Recommendations',
          style: GoogleFonts.inter(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 8),

        // Glowing Cyan Underline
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

        // Bullet Items
        _buildBulletItem('Stay active and include regular exercise'),
        const SizedBox(height: 8),
        _buildBulletItem('Add magnesium and protein-rich foods to your diet'),
        const SizedBox(height: 8),
        _buildBulletItem('Maintain consistent sleep patterns'),
      ],
    );
  }

  Widget _buildBulletItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2.0, right: 8.0),
          child: Text(
            '•',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.white70,
            ),
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: const Color(0xFFCBD5E1),
              height: 1.35,
            ),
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
          // 1. Hormone Regulation Score (Navigates to DopamineHormoneScreen)
          InkWell(
            onTap: () {
              setState(() => _isScoreDropdownOpen = false);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const DopamineHormoneScreen(),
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

          // 2. Overall Wellness Profile (Current Active Page)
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
                      color: const Color(0xFF16323B),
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
