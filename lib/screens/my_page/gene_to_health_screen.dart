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
import 'dopamine_hormone_screen.dart';
import 'genotype_wellness_screen.dart';
import 'slc6a4_heart_score_screen.dart';

class GeneToHealthScreen extends StatefulWidget {
  final bool isStandalone;
  final bool showAppBar;

  const GeneToHealthScreen({
    super.key,
    this.isStandalone = true,
    this.showAppBar = true,
  });

  @override
  State<GeneToHealthScreen> createState() => _GeneToHealthScreenState();
}

class _GeneToHealthScreenState extends State<GeneToHealthScreen>
    with SingleTickerProviderStateMixin {
  bool _isPhenotype = false;
  String _selectedGene = 'SLC6A4';
  bool _isHeaderDropdownOpen = false;
  int _selectedHeaderOptionIndex = 0;
  bool _isGeneListExpanded = false;
  bool _isSidebarOpen = false;
  late AnimationController _dnaFloatController;

  final Map<String, Map<String, dynamic>> _genesData = {
    'SLC6A4': {
      'fullName': 'Serotonin Transporter Gene',
      'tagline': 'anxiety and emotional regulation.',
      'score': 66,
      'iconColor': const Color(0xFFFFB703),
      'desc1':
          'Your SLC6A4 genotype score of 66% indicates a moderate efficiency in serotonin transport. This gene plays a vital role in regulating serotonin levels in the brain, influencing mood, emotional balance, and how you respond to stress.',
      'desc2':
          'A moderate score suggests that while your serotonin system is functional, you may experience mild sensitivity to stress or fluctuating moods under challenging circumstances. Supporting your mental wellness through stress management techniques, mindfulness, and a balanced lifestyle can help optimize your serotonin function.',
      'about':
          'SLC6A4 is a gene that encodes the serotonin transporter protein. This protein helps transport serotonin (a neurotransmitter known as the "feel-good chemical") from the spaces between nerve cells back into the cells. The SLC6A4 gene plays an important role in mood regulation, stress response, and emotional well-being.',
      'strengths': [
        {'score': '76.96 %', 'name': 'Heart'},
        {'score': '89.77 %', 'name': 'kidney'},
        {'score': '8.78 %', 'name': 'Brain'},
        {'score': '72.22 %', 'name': 'intestine'},
        {'score': '88.05 %', 'name': 'HCV Antibody'},
      ],
      'weaknesses': [
        {'score': '23.05 %', 'name': 'Teeth'},
        {'score': '34.05 %', 'name': 'Skin'},
        {'score': '59.05 %', 'name': 'Eyes'},
        {'score': '22.05 %', 'name': 'HCV Antibody'},
      ],
    },
    'COMT': {
      'fullName': 'Catechol-O-Methyltransferase',
      'tagline':
          'cognitive functions like memory and decision-making, linked to executive .......',
      'score': 72,
      'iconColor': const Color(0xFF00D2FF),
      'desc1':
          'Your COMT genotype score of 72% indicates balanced dopamine breakdown in the prefrontal cortex, supporting executive function, focus, and memory.',
      'desc2':
          'A balanced score offers a good equilibrium between working memory efficiency and cognitive flexibility under stressful conditions.',
      'about':
          'COMT is an enzyme that breaks down catecholamines like dopamine, epinephrine, and norepinephrine in the brain, playing a crucial role in cognitive processing and stress management.',
      'strengths': [
        {'score': '82.40 %', 'name': 'Prefrontal'},
        {'score': '78.10 %', 'name': 'Memory'},
        {'score': '74.50 %', 'name': 'Focus'},
        {'score': '70.20 %', 'name': 'Alertness'},
      ],
      'weaknesses': [
        {'score': '31.20 %', 'name': 'Stress Flex'},
        {'score': '42.10 %', 'name': 'Fatigue'},
      ],
    },
    'OXTR': {
      'fullName': 'Oxytocin Receptor Gene',
      'tagline': 'social behavior, empathy, and stress response.',
      'score': 81,
      'iconColor': const Color(0xFF00E599),
      'desc1':
          'Your OXTR genotype score of 81% suggests high sensitivity to oxytocin, fostering strong social attachment, high empathy, and healthy emotional resilience.',
      'desc2':
          'High receptivity enables positive social interactions and emotional bonding, which act as natural buffers against acute psychological stress.',
      'about':
          'The OXTR gene provides instructions for making the oxytocin receptor protein, essential for bonding, trust, emotional processing, and social communication.',
      'strengths': [
        {'score': '88.90 %', 'name': 'Empathy'},
        {'score': '85.40 %', 'name': 'Social Bond'},
        {'score': '81.20 %', 'name': 'Recovery'},
      ],
      'weaknesses': [
        {'score': '38.50 %', 'name': 'Reactivity'},
        {'score': '29.10 %', 'name': 'Isolation'},
      ],
    },
    'MAOA': {
      'fullName': 'Monoamine Oxidase A',
      'tagline': 'aggression, impulse control and emotional regulation.',
      'score': 68,
      'iconColor': const Color(0xFFFF8A00),
      'desc1':
          'Your MAOA genotype score of 68% indicates balanced degradation of serotonin and dopamine, supporting impulse control and mood equilibrium.',
      'desc2':
          'Maintaining regular sleep and stress reduction practices helps support healthy enzymatic activity of MAOA in the nervous system.',
      'about':
          'MAOA encodes an enzyme responsible for degrading neurotransmitters such as serotonin, norepinephrine, and dopamine, essential for behavioral self-regulation and emotional control.',
      'strengths': [
        {'score': '79.20 %', 'name': 'Impulse Ctrl'},
        {'score': '75.60 %', 'name': 'Mood Stbl'},
        {'score': '71.10 %', 'name': 'Composure'},
      ],
      'weaknesses': [
        {'score': '33.40 %', 'name': 'Impatience'},
        {'score': '27.80 %', 'name': 'Agitation'},
      ],
    },
  };

  @override
  void initState() {
    super.initState();
    _dnaFloatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _dnaFloatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthDataProvider>();
    final activeData = _genesData[_selectedGene] ?? _genesData['SLC6A4']!;
    final strengths = activeData['strengths'] as List<Map<String, String>>;
    final weaknesses = activeData['weaknesses'] as List<Map<String, String>>;
    final int scoreValue = activeData['score'] as int;

    return Scaffold(
      backgroundColor: const Color(0xFF030704),
      body: Stack(
        children: [
          // 1. Extreme Bottom Left Corner Flash Green Glow
          Positioned(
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
          ),

          // Tap outside to dismiss active overlays
          SafeArea(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                if (_isHeaderDropdownOpen || _isGeneListExpanded) {
                  setState(() {
                    _isHeaderDropdownOpen = false;
                    _isGeneListExpanded = false;
                  });
                }
              },
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 10.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Bar (Back, Dynamic "Phenotype" / "Genotype" Title, Cyborg Icon)
                    if (widget.isStandalone && widget.showAppBar) ...[
                      const SizedBox(height: 12),
                      _buildTopBar(context),
                      const SizedBox(height: 16),
                    ],

                    // 1. Genotype / Phenotype Segmented Pill Switch (Image 1)
                    Center(
                      child: SegmentedPillSwitch(
                        isPhenotype: _isPhenotype,
                        onModeChanged: (val) {
                          setState(() => _isPhenotype = val);
                        },
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 2. Gene-to-Health Overview Title & Dropdown Chevron (Image 1)
                    _buildGeneToHealthOverviewHeader(),
                    const SizedBox(height: 14),

                    // 3. DNA Helix Stage with Overlays (Float images & cards always visible)
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Base DNA Helix & Float Cards (Always visible — never hidden)
                        _buildDnaPedestalSection(),

                        // Overlay 1: Header Dropdown Options — appears ON TOP of DNA image
                        if (_isHeaderDropdownOpen)
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            child: _buildHeaderDropdownOptions(),
                          ),

                        // Overlay 2: Gene Cards List — appears ON TOP of DNA image
                        if (_isGeneListExpanded)
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            child: _buildGeneCardList(),
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // 4. Selected Gene Genotype Score Title & Speedometer Gauge
                    _buildGaugeSection(scoreValue),

                    // 5. Glowing Horizon Arc (Snug fit right below the meter)
                    Transform.translate(
                      offset: const Offset(0, -22),
                      child: const GlowingHorizonArc(
                        height: 28,
                        leftColor: Color(0xFFFFB703),
                        centerColor: Color(0xFFFFC700),
                        rightColor: Color(0xFFFFB703),
                      ),
                    ),
                    const SizedBox(height: 4),

                    // 6. Selected Gene Detailed Card
                    _buildGeneDetailCard(activeData, scoreValue),
                    const SizedBox(height: 28),

                    // 7. ABOUT Selected Gene (with lengthy underline)
                    _buildAboutGeneSection(activeData),
                    const SizedBox(height: 28),

                    // 8. Organwise Score (Strengths & Weaknesses - exactly 3 cards per line)
                    _buildOrganwiseScoreSection(strengths, weaknesses),
                    const SizedBox(height: 52),
                  ],
                ),
              ),
            ),
          ),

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
                selectedHormoneOption: HormoneOption.geneToHealth,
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
                      // Already on Gene-to-Health screen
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

  // --- Top App Bar ---
  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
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

  // --- Gene-to-Health Overview Header (Image 1) ---
  Widget _buildGeneToHealthOverviewHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Gene-to-Health Overview',
          style: GoogleFonts.orbitron(
            fontSize: 18.5,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {
            setState(() {
              // Tapping header dropdown icon closes 4-gene list and toggles header dropdown
              _isGeneListExpanded = false;
              _isHeaderDropdownOpen = !_isHeaderDropdownOpen;
            });
          },
          child: AnimatedRotation(
            turns: _isHeaderDropdownOpen ? 0.5 : 0.0,
            duration: const Duration(milliseconds: 250),
            child: Image.asset(
              AppAssets.dropDownArrow,
              width: 28,
              height: 28,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Icon(
                _isHeaderDropdownOpen
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --- Header Dropdown Options (Hormone Regulation / Overall Wellness - Exactly matching Hormone Screen) ---
  Widget _buildHeaderDropdownOptions() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {},
      child: Container(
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
                setState(() {
                  _selectedHeaderOptionIndex = 0;
                  _isHeaderDropdownOpen = false;
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DopamineHormoneScreen(),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: _selectedHeaderOptionIndex == 0
                      ? const Color(0xFF0F232B)
                      : const Color(0xFF141E28),
                  borderRadius: BorderRadius.circular(16),
                  border: _selectedHeaderOptionIndex == 0
                      ? Border.all(color: const Color(0xFF1B6B7C), width: 1.2)
                      : null,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: _selectedHeaderOptionIndex == 0
                            ? const Color(0xFF1B3D48)
                            : const Color(0xFF222C36),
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
                                size: 22,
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
                setState(() {
                  _selectedHeaderOptionIndex = 1;
                  _isHeaderDropdownOpen = false;
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GenotypeWellnessScreen(),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: _selectedHeaderOptionIndex == 1
                      ? const Color(0xFF0F232B)
                      : const Color(0xFF141E28),
                  borderRadius: BorderRadius.circular(16),
                  border: _selectedHeaderOptionIndex == 1
                      ? Border.all(color: const Color(0xFF1B6B7C), width: 1.2)
                      : null,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: _selectedHeaderOptionIndex == 1
                            ? const Color(0xFF1B3D48)
                            : const Color(0xFF222C36),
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
                                Icons.favorite_outline_rounded,
                                color: Colors.white,
                                size: 22,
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
      ),
    );
  }

  // --- Interactive Gene Cards List (Opened ONLY by Floating Gene Cards Click) ---
  Widget _buildGeneCardList() {
    final genes = _genesData.keys.toList();

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {}, // Absorbs taps so touching inside the menu never dismisses
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF070B0E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF222C36), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.8),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: genes.map((geneKey) {
            final item = _genesData[geneKey]!;
            final isSelected = _selectedGene == geneKey;
            final isLast = geneKey == genes.last;
            final iconColor = item['iconColor'] as Color;

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                setState(() {
                  _selectedGene = geneKey;
                });
              },
              child: Container(
                margin: EdgeInsets.only(bottom: isLast ? 0 : 8),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Main Card Container
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF0E141A)
                            : const Color(0xFF2C3238),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF3E4852)
                              : const Color(0xFF384048),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isSelected
                                ? const Color(
                                    0xFFFFB703,
                                  ).withValues(alpha: 0.15)
                                : Colors.black.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // DNA Helix Icon (AppAssets.dnaOption with original gene color)
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xFF182026),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: iconColor.withValues(alpha: 0.35),
                                width: 1.0,
                              ),
                            ),
                            child: Center(
                              child: Image.asset(
                                AppAssets.dnaOption,
                                width: 22,
                                height: 22,
                                color: iconColor,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(
                                      Icons.biotech_rounded,
                                      color: iconColor,
                                      size: 22,
                                    ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '$geneKey (${item['fullName']})',
                                  style: GoogleFonts.inter(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item['tagline'] as String,
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: isSelected
                                        ? const Color(0xFFB0BAC5)
                                        : Colors.white70,
                                    height: 1.25,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Top Left Yellow Selection Dot matching Screenshot
                    if (isSelected)
                      Positioned(
                        top: -4,
                        left: 14,
                        child: Container(
                          width: 11,
                          height: 11,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFFFB703),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFFFB703),
                                blurRadius: 6,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // --- 3D Glowing DNA Helix on Holographic Pedestal with Floating Callouts & Glowing Green Dots (Image 1) ---
  Widget _buildDnaPedestalSection() {
    return AnimatedBuilder(
      animation: _dnaFloatController,
      builder: (context, child) {
        final floatOffset = 6.0 * _dnaFloatController.value;
        return SizedBox(
          height: 380,
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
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
                    secondaryColor: Color(0xFF0055FF),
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
                    AppAssets.newdna,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      AppAssets.dnaHelix,
                      fit: BoxFit.contain,
                      errorBuilder: (context, err, st) => const Icon(
                        Icons.biotech_rounded,
                        color: AppColors.neonCyan,
                        size: 110,
                      ),
                    ),
                  ),
                ),
              ),

              // Floating Callouts & Green Dots (Always visible — appear behind overlays)
              ...[
                // 4. Top Left Callout: DRD4
                Positioned(
                  top: 20 + floatOffset,
                  left: 2,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedGene = 'DRD4';
                        _isHeaderDropdownOpen = false;
                        _isGeneListExpanded = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0C1922).withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _selectedGene == 'DRD4'
                              ? AppColors.neonCyan
                              : const Color(0xFF1E3A4A),
                          width: 1.3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF00D2FF,
                            ).withValues(alpha: 0.20),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'DRD4',
                            style: GoogleFonts.orbitron(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '(Dopamine\nReceptor D4)',
                            style: GoogleFonts.inter(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Glowing Green Dot connecting DRD4 to DNA
                Positioned(
                  top: 36 + floatOffset,
                  left: 126,
                  child: const _GlowingHotspotDot(
                    color: Color(0xFF00E599),
                    size: 11,
                  ),
                ),

                // 5. Upper Right Callout: OXTR
                Positioned(
                  top: 24 + floatOffset,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedGene = 'OXTR';
                        _isHeaderDropdownOpen = false;
                        _isGeneListExpanded = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0E1A22).withValues(alpha: 0.90),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedGene == 'OXTR'
                              ? AppColors.neonCyan
                              : const Color(0xFF243A48),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'OXTR',
                            style: GoogleFonts.orbitron(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                          Text(
                            '(Oxytocin Receptor Gene)',
                            style: GoogleFonts.inter(
                              fontSize: 7.5,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 6. Middle Left Callout: Blood Oxygen Saturation (SpO2) 98% (White Border Box)
                Positioned(
                  top: 96 + floatOffset,
                  left: 2,
                  child: Container(
                    width: 126,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF081016).withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.95),
                        width: 1.6,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withValues(alpha: 0.15),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Blood Oxygen\nSaturation (SpO2)',
                          style: GoogleFonts.inter(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '98%',
                          style: GoogleFonts.orbitron(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Glowing Green Hotspot Dot for SLC6A4 (Independent Position)
                Positioned(
                  top: 156 + floatOffset,
                  right: 116,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedGene = 'SLC6A4';
                        _isHeaderDropdownOpen = false;
                        _isGeneListExpanded = true;
                      });
                    },
                    child: const _GlowingHotspotDot(
                      color: Color(0xFF00E599),
                      size: 15,
                      hasIntenseAura: true,
                    ),
                  ),
                ),

                // 7. Middle Right Callout: SLC6A4 Card (Independent Position)
                Positioned(
                  top: 148 + floatOffset,
                  right: 2,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedGene = 'SLC6A4';
                        _isHeaderDropdownOpen = false;
                        _isGeneListExpanded = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF08161A).withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _selectedGene == 'SLC6A4'
                              ? const Color(0xFF00E599)
                              : const Color(0xFF00D2FF),
                          width: 1.6,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF00E599,
                            ).withValues(alpha: 0.35),
                            blurRadius: 14,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'SLC6A4',
                            style: GoogleFonts.orbitron(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '(Serotonin\nTransporter Gene)',
                            style: GoogleFonts.inter(
                              fontSize: 9.8,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 8. Lower Left Callout: COMT Card (Independent Position)
                Positioned(
                  top: 190 + floatOffset,
                  left: 2,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedGene = 'COMT';
                        _isHeaderDropdownOpen = false;
                        _isGeneListExpanded = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0B1924).withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _selectedGene == 'COMT'
                              ? AppColors.neonCyan
                              : const Color(0xFF1D3E52),
                          width: 1.3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF00D2FF,
                            ).withValues(alpha: 0.20),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'COMT',
                            style: GoogleFonts.orbitron(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '(Catechol-O-\nMethyltransferase)',
                            style: GoogleFonts.inter(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Glowing Green Hotspot Dot for COMT (Independent Position)
                Positioned(
                  top: 198 + floatOffset,
                  left: 98,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedGene = 'COMT';
                        _isHeaderDropdownOpen = false;
                        _isGeneListExpanded = true;
                      });
                    },
                    child: const _GlowingHotspotDot(
                      color: Color(0xFF00E599),
                      size: 13,
                      hasIntenseAura: true,
                    ),
                  ),
                ),

                // 9. Lower Bottom Left Callout: OXTR
                Positioned(
                  bottom: 60 + floatOffset,
                  left: 18,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedGene = 'OXTR';
                        _isHeaderDropdownOpen = false;
                        _isGeneListExpanded = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0E1A22).withValues(alpha: 0.88),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF223845),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'OXTR',
                            style: GoogleFonts.orbitron(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '(Oxytocin Receptor Gene)',
                            style: GoogleFonts.inter(
                              fontSize: 7.5,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  // --- Selected Gene Genotype Score Header & Gauge ---
  Widget _buildGaugeSection(int scoreValue) {
    return Center(
      child: Column(
        children: [
          Text(
            _selectedGene,
            textAlign: TextAlign.center,
            style: GoogleFonts.orbitron(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Genotype Score',
            textAlign: TextAlign.center,
            style: GoogleFonts.orbitron(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 18),
          RadialSpeedometerGauge(
            value: scoreValue.toDouble(),
            maxValue: 80,
            size: 260,
            activeColor: const Color(0xFFFFC700),
            glowColor: const Color(0xFFFFC700).withValues(alpha: 0.45),
          ),
        ],
      ),
    );
  }

  // --- Selected Gene Detailed Card ---
  Widget _buildGeneDetailCard(Map<String, dynamic> activeData, int scoreValue) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0C1922), Color(0xFF081016)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF00D2FF), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D2FF).withValues(alpha: 0.20),
            blurRadius: 18,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_selectedGene\n(${activeData['fullName']})',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                'Genotype Score: ',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Text(
                '$scoreValue%',
                style: GoogleFonts.orbitron(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFFFC700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            activeData['desc1'] as String,
            style: GoogleFonts.inter(
              fontSize: 12.8,
              fontWeight: FontWeight.w400,
              color: AppColors.textPrimary.withValues(alpha: 0.92),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            activeData['desc2'] as String,
            style: GoogleFonts.inter(
              fontSize: 12.8,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  // --- ABOUT Selected Gene (Image 2 Style) ---
  Widget _buildAboutGeneSection(Map<String, dynamic> activeData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              'ABOUT $_selectedGene ',
              style: GoogleFonts.inter(
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
            Expanded(
              child: Text(
                activeData['fullName'] as String,
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: Colors.white70,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Lengthy Glowing Colored Underline Bar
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
        const SizedBox(height: 14),

        Text(
          activeData['about'] as String,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.85),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  // --- Organwise Score (Strengths & Weaknesses - Exactly 3 Cards Per Row) ---
  Widget _buildOrganwiseScoreSection(
    List<Map<String, String>> strengths,
    List<Map<String, String>> weaknesses,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$_selectedGene Organwise  Score',
          style: GoogleFonts.orbitron(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 16),

        // Strengths Header
        Text(
          'Strengths :',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF00E599),
          ),
        ),
        const SizedBox(height: 10),

        // Strengths Grid (3 cards per row)
        LayoutBuilder(
          builder: (context, constraints) {
            const spacing = 8.0;
            final cardWidth = (constraints.maxWidth - (spacing * 2)) / 3;

            return Wrap(
              spacing: spacing,
              runSpacing: 10.0,
              children: strengths.map((item) {
                return SizedBox(
                  width: cardWidth,
                  child: _buildOrganScoreCard(
                    score: item['score']!,
                    name: item['name']!,
                    isStrength: true,
                  ),
                );
              }).toList(),
            );
          },
        ),
        const SizedBox(height: 24),

        // Weakness Header
        Text(
          'Weakness :',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: const Color(0xFFFF4848),
          ),
        ),
        const SizedBox(height: 10),

        // Weakness Grid (3 cards in row 1, remaining in row 2)
        LayoutBuilder(
          builder: (context, constraints) {
            const spacing = 8.0;
            final cardWidth = (constraints.maxWidth - (spacing * 2)) / 3;

            return Wrap(
              spacing: spacing,
              runSpacing: 10.0,
              children: weaknesses.map((item) {
                return SizedBox(
                  width: cardWidth,
                  child: _buildOrganScoreCard(
                    score: item['score']!,
                    name: item['name']!,
                    isStrength: false,
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  // --- Organ Score Card (Strengths & Weaknesses) ---
  Widget _buildOrganScoreCard({
    required String score,
    required String name,
    required bool isStrength,
  }) {
    final borderColor = isStrength
        ? const Color(0xFF00E599)
        : const Color(0xFFFF4848);
    final bgColor = isStrength
        ? const Color(0xFF05170B)
        : const Color(0xFF170608);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1.3),
        boxShadow: [
          BoxShadow(color: borderColor.withValues(alpha: 0.18), blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            score,
            style: GoogleFonts.orbitron(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: borderColor,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            name,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// --- Glowing Hotspot Dot with Animated Radial Pulsing Halo ---
class _GlowingHotspotDot extends StatefulWidget {
  final Color color;
  final double size;
  final bool hasIntenseAura;

  const _GlowingHotspotDot({
    required this.color,
    required this.size,
    this.hasIntenseAura = false,
  });

  @override
  State<_GlowingHotspotDot> createState() => _GlowingHotspotDotState();
}

class _GlowingHotspotDotState extends State<_GlowingHotspotDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final scale = 1.0 + (_controller.value * 0.45);
        final auraOpacity = 0.85 - (_controller.value * 0.40);

        return Stack(
          alignment: Alignment.center,
          children: [
            // Outermost Radiant Glow Halo
            if (widget.hasIntenseAura)
              Container(
                width: widget.size * 3.4,
                height: widget.size * 3.4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      widget.color.withValues(alpha: 0.50 * auraOpacity),
                      widget.color.withValues(alpha: 0.15 * auraOpacity),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),

            // Pulsing Ring
            Transform.scale(
              scale: scale,
              child: Container(
                width: widget.size * 2.2,
                height: widget.size * 2.2,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color.withValues(alpha: 0.35 * auraOpacity),
                ),
              ),
            ),

            // Inner Core Dot
            Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color,
                boxShadow: [
                  BoxShadow(
                    color: widget.color,
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
