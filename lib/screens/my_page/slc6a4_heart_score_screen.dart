import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/my_page_sidebar.dart';
import '../../widgets/semi_circle_range_gauge.dart';
import 'blood_health_overview_screen.dart';
import 'dopamine_hormone_screen.dart';
import 'gene_to_health_screen.dart';
import 'genotype_wellness_screen.dart';

class Slc6a4HeartScoreScreen extends StatefulWidget {
  final bool isStandalone;
  final int initialSectionIndex;

  const Slc6a4HeartScoreScreen({
    super.key,
    this.isStandalone = true,
    this.initialSectionIndex = 0,
  });

  @override
  State<Slc6a4HeartScoreScreen> createState() => _Slc6a4HeartScoreScreenState();
}

class _Slc6a4HeartScoreScreenState extends State<Slc6a4HeartScoreScreen> {
  final Map<int, bool> _expandedState = {0: true, 1: true, 2: true};
  bool _isSidebarOpen = false;
  late int _selectedSectionIndex;

  final List<String> _sectionTitles = [
    'SLC6A4 Heart Score',
    'Dopamine Hormone',
    'Gene to Health',
    'Blood Health',
    'Genotype Wellness',
  ];

  final List<List<Color>> _sectionGlows = [
    // 0: SLC6A4 Heart Score (Green-Yellow / Lime-Gold)
    [
      const Color(0xFFCCFF00).withValues(alpha: 0.70),
      const Color(0xFF84CC16).withValues(alpha: 0.45),
      const Color(0xFF365314).withValues(alpha: 0.20),
      Colors.transparent,
    ],
    // 1: Dopamine Hormone (Neon Green)
    [
      const Color(0xFF00E599).withValues(alpha: 0.65),
      const Color(0xFF00A86B).withValues(alpha: 0.40),
      const Color(0xFF004D30).withValues(alpha: 0.18),
      Colors.transparent,
    ],
    // 2: Gene to Health (Orange Gold)
    [
      const Color(0xFFFF8A00).withValues(alpha: 0.65),
      const Color(0xFFD46000).withValues(alpha: 0.40),
      const Color(0xFF5A2800).withValues(alpha: 0.18),
      Colors.transparent,
    ],
    // 3: Blood Health (Cyan Blue)
    [
      const Color(0xFF00D2FF).withValues(alpha: 0.65),
      const Color(0xFF0077B6).withValues(alpha: 0.40),
      const Color(0xFF003554).withValues(alpha: 0.18),
      Colors.transparent,
    ],
    // 4: Genotype Wellness (Emerald Green)
    [
      const Color(0xFF00E599).withValues(alpha: 0.65),
      const Color(0xFF00B4D8).withValues(alpha: 0.35),
      const Color(0xFF0F2B20).withValues(alpha: 0.18),
      Colors.transparent,
    ],
  ];

  final List<Map<String, dynamic>> _ranges = [
    {
      'val': '< 4.46 mcg/dL',
      'tier': 'VERY LOW',
      'color': const Color(0xFFFF4D4D),
    },
    {
      'val': '< 6.46 mcg/dL',
      'tier': 'OPTIMAL',
      'color': const Color(0xFFD4E157),
    },
    {'val': '< 8.46 mcg/dL', 'tier': 'LOW', 'color': const Color(0xFFFF8A50)},
    {
      'val': '88.46 -9.2 mcg/dL',
      'tier': 'HIGH',
      'color': const Color(0xFF66BB6A),
    },
    {
      'val': '4.46 mcg/dL',
      'tier': 'MODERATE',
      'color': const Color(0xFFFFD54F),
    },
    {
      'val': '<10.46 -22.0 mg/dL',
      'tier': 'VERY HIGH',
      'color': const Color(0xFF00E599),
    },
  ];

  final List<Map<String, String>> _impactedParameters = [
    {
      'title': 'Heart Rate Variability (HRV)',
      'desc':
          'SLC6A4 gene variations can influence stress response, indirectly affecting HRV and overall heart adaptability.',
    },
    {
      'title': 'Resting Heart Rate (RHR)',
      'desc':
          'Altered serotonin transport (regulated by SLC6A4) can impact resting heart rate due to its role in autonomic nervous system balance.',
    },
    {
      'title': 'Stress Tolerance and Recovery',
      'desc':
          'The gene is closely tied to serotonin transport, affecting how quickly the heart and body recover from stress.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedSectionIndex = widget.initialSectionIndex;
  }

  @override
  Widget build(BuildContext context) {
    final currentGlow = _sectionGlows[_selectedSectionIndex];
    final currentTitle = _sectionTitles[_selectedSectionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFF070B09),
      body: Stack(
        children: [
          // 1. Top Center Radiant Flashlight Glow (Exact Mentzer Screen effect)
          Positioned(
            top: -40,
            left: 0,
            right: 0,
            height: 410,
            child: IgnorePointer(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.0, -0.75),
                    radius: 0.95,
                    colors: currentGlow,
                    stops: const [0.0, 0.35, 0.70, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // 2. Bottom Ambient Subtle Glow
          Positioned(
            bottom: -60,
            left: 0,
            right: 0,
            height: 380,
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.0, 0.85),
                    radius: 0.90,
                    colors: [
                      const Color(0xFF84CC16).withValues(alpha: 0.25),
                      const Color(0xFF365314).withValues(alpha: 0.10),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // Main Layout
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 12),

                // Top Bar (Back Button + Title) - Only for SLC6A4 Heart Score
                if (_selectedSectionIndex == 0) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            if (Navigator.canPop(context)) {
                              Navigator.pop(context);
                            }
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        Text(
                          currentTitle,
                          style: GoogleFonts.orbitron(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(width: 48), // Balances the back icon for centered alignment
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // Active Section Body
                Expanded(
                  child: _buildCurrentSectionBody(),
                ),
              ],
            ),
          ),

          // Sliding MyPage Sidebar (Options ONLY, No Images)
          MyPageSidebar(
            isOpen: _isSidebarOpen,
            selectedIndex: _selectedSectionIndex,
            onClose: () {
              setState(() => _isSidebarOpen = false);
            },
            onItemSelected: (index) {
              setState(() {
                _selectedSectionIndex = index;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentSectionBody() {
    switch (_selectedSectionIndex) {
      case 1:
        return const DopamineHormoneScreen();
      case 2:
        return const GeneToHealthScreen();
      case 3:
        return const BloodHealthOverviewScreen();
      case 4:
        return const GenotypeWellnessScreen();
      case 0:
      default:
        return _buildSlc6a4HeartScoreBody();
    }
  }

  Widget _buildSlc6a4HeartScoreBody() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // Score Value & Optimal Tag (Left-aligned as in Figma)
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '76.9',
                  style: GoogleFonts.orbitron(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '%',
                  style: GoogleFonts.orbitron(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              'optimal',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.75),
              ),
            ),

            const SizedBox(height: 18),

            // Semi-Circular Speedometer Gauge with Smooth Oscillation between Optimal and High
            const Center(
              child: SemiCircleRangeGauge(
                value: 76.9,
                minValue: 0,
                maxValue: 100,
                size: 330,
                statusLabel: 'Moderate 36.7',
                enableOscillation: true,
                oscillationMin: 55.0,
                oscillationMax: 76.0,
              ),
            ),

            const SizedBox(height: 28),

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

            // RANGES 2x3 Grid (Matching Figma & Mentzer design)
            _buildRangesGrid(),

            const SizedBox(height: 28),

            // Parameters that are generally impacted title
            Text(
              'Parameters that are generally impacted by LDL Cholesterol:',
              style: GoogleFonts.inter(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
                letterSpacing: 0.2,
              ),
            ),

            const SizedBox(height: 16),

            // Impacted Parameters List (Accordions)
            ...List.generate(_impactedParameters.length, (index) {
              final param = _impactedParameters[index];
              final isExpanded = _expandedState[index] ?? true;

              return _buildParameterAccordionCard(
                index: index,
                title: param['title']!,
                desc: param['desc']!,
                isExpanded: isExpanded,
                onToggle: () {
                  setState(() {
                    _expandedState[index] = !isExpanded;
                  });
                },
              );
            }),

            const SizedBox(height: 28),

            // ABOUT SLC6A4 Heart Score (76.9 %) Section
            Text(
              'ABOUT SLC6A4 Heart Score (76.9 %)',
              style: GoogleFonts.orbitron(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'The SLC6A4 Heart Score is an indicator of how variations in the SLC6A4 gene — which encodes the serotonin transporter — may influence cardiovascular health, particularly in relation to stress response, heart rate regulation, and emotional well-being.',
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
    );
  }

  Widget _buildRangesGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _ranges.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 12,
        childAspectRatio: 2.35,
      ),
      itemBuilder: (context, index) {
        final item = _ranges[index];
        final color = item['color'] as Color;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF101614),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF1E2822)),
          ),
          child: Row(
            children: [
              // Glowing Color Squircle
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.4),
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
                      item['val'] as String,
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
                      item['tier'] as String,
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withValues(alpha: 0.75),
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
    required String title,
    required String desc,
    required bool isExpanded,
    required VoidCallback onToggle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF121A15),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF202C24), width: 1.2),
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
                      color: const Color(0xFF1C2820),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.warningYellow.withValues(alpha: 0.4),
                      ),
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
                      title,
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
                  desc,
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
