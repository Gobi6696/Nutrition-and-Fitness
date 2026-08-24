import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import 'my_page/blood_health_overview_screen.dart';
import 'my_page/dopamine_hormone_screen.dart';
import 'my_page/gene_to_health_screen.dart';
import 'my_page/genotype_wellness_screen.dart';
import 'my_page/slc6a4_heart_score_screen.dart';

class MyPageHubScreen extends StatefulWidget {
  final int initialIndex;

  const MyPageHubScreen({super.key, this.initialIndex = 4});

  @override
  State<MyPageHubScreen> createState() => _MyPageHubScreenState();
}

class _MyPageHubScreenState extends State<MyPageHubScreen> {
  late int _currentIndex;
  late PageController _pageController;

  final List<Map<String, dynamic>> _tabs = [
    {
      'title': 'Genotype Wellness',
      'screenTitle': 'Genotype Wellness',
      'subtitle': '73% Overall Score',
      'icon': Icons.health_and_safety_rounded,
      'color': AppColors.neonCyan,
      'glowColors': [
        const Color(0xFF00D2FF).withValues(alpha: 0.65),
        const Color(0xFF0077B6).withValues(alpha: 0.40),
        const Color(0xFF003554).withValues(alpha: 0.18),
        Colors.transparent,
      ],
    },
    {
      'title': 'Dopamine Hormone',
      'screenTitle': 'Dopamine Hormone',
      'subtitle': '76% Dopamine Score',
      'icon': Icons.bolt_rounded,
      'color': AppColors.neonGreen,
      'glowColors': [
        const Color(0xFF00E599).withValues(alpha: 0.65),
        const Color(0xFF00A86B).withValues(alpha: 0.40),
        const Color(0xFF004D30).withValues(alpha: 0.18),
        Colors.transparent,
      ],
    },
    {
      'title': 'Gene to Health',
      'screenTitle': 'Gene to Health',
      'subtitle': '66% Genetics Score',
      'icon': Icons.biotech_rounded,
      'color': const Color(0xFFFF8A00),
      'glowColors': [
        const Color(0xFFFF8A00).withValues(alpha: 0.65),
        const Color(0xFFD46000).withValues(alpha: 0.40),
        const Color(0xFF5A2800).withValues(alpha: 0.18),
        Colors.transparent,
      ],
    },
    {
      'title': 'Blood Health',
      'screenTitle': 'Blood Health',
      'subtitle': '73% Blood Quality',
      'icon': Icons.bloodtype_rounded,
      'color': AppColors.neonCyan,
      'glowColors': [
        const Color(0xFF00D2FF).withValues(alpha: 0.65),
        const Color(0xFF0077B6).withValues(alpha: 0.40),
        const Color(0xFF003554).withValues(alpha: 0.18),
        Colors.transparent,
      ],
    },
    {
      'title': 'SLC6A4 Heart Score',
      'screenTitle': 'SLC6A4 Heart Score',
      'subtitle': '76.9% Optimal Score',
      'icon': Icons.favorite_rounded,
      'color': const Color(0xFFCCFF00),
      'glowColors': [
        const Color(0xFFCCFF00).withValues(alpha: 0.70),
        const Color(0xFF84CC16).withValues(alpha: 0.45),
        const Color(0xFF365314).withValues(alpha: 0.20),
        Colors.transparent,
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabSelected(int index) {
    setState(() => _currentIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeTab = _tabs[_currentIndex];
    final glowColors = activeTab['glowColors'] as List<Color>;

    return Scaffold(
      backgroundColor: const Color(0xFF070B09),
      body: Stack(
        children: [
          // 1. Top Radiant Flashlight Ambient Glow (Mentzer style, adapts dynamically)
          Positioned(
            top: -40,
            left: 0,
            right: 0,
            height: 420,
            child: IgnorePointer(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.0, -0.75),
                    radius: 0.95,
                    colors: glowColors,
                    stops: const [0.0, 0.35, 0.70, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // 2. Bottom Subtle Ambient Glow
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
                      (activeTab['color'] as Color).withValues(alpha: 0.22),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // Main Layout
          SafeArea(
            child: Column(
              children: [
                // Clean Top App Bar (Back button + Current Screen Title + Screen Switcher)
                _buildTopAppBar(context),

                // PageView with all 5 screens (Clean, without horizontal tab scrollbar)
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() => _currentIndex = index);
                    },
                    physics: const BouncingScrollPhysics(),
                    children: const [
                      GenotypeWellnessScreen(isStandalone: false),
                      DopamineHormoneScreen(isStandalone: false),
                      GeneToHealthScreen(isStandalone: false),
                      BloodHealthOverviewScreen(isStandalone: false),
                      Slc6a4HeartScoreScreen(isStandalone: false),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar(BuildContext context) {
    final activeTab = _tabs[_currentIndex];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        children: [
          // Circular Translucent Back Button (Figma/Mentzer style)
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF1B241D).withValues(alpha: 0.85),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.15),
                  width: 1.0,
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Screen Title (Dynamic, No "MY PAGE" text, No overflow)
          Expanded(
            child: Text(
              activeTab['screenTitle'] as String,
              style: GoogleFonts.orbitron(
                fontSize: 18.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // Screen Switcher Modal Button (Neat floating circle icon on right)
          GestureDetector(
            onTap: () => _showScreenPicker(context),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF1B241D).withValues(alpha: 0.85),
                border: Border.all(
                  color: (activeTab['color'] as Color).withValues(alpha: 0.35),
                  width: 1.0,
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.dashboard_customize_rounded,
                  color: activeTab['color'] as Color,
                  size: 19,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showScreenPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0C1410),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Select Screen',
                      style: GoogleFonts.orbitron(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.8,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Colors.white70,
                        size: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...List.generate(_tabs.length, (index) {
                  final tab = _tabs[index];
                  final isSelected = index == _currentIndex;
                  final color = tab['color'] as Color;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? color.withValues(alpha: 0.12)
                          : const Color(0xFF141C17),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected ? color : const Color(0xFF222F27),
                        width: isSelected ? 1.4 : 1.0,
                      ),
                    ),
                    child: ListTile(
                      dense: true,
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.18),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          tab['icon'] as IconData,
                          color: color,
                          size: 18,
                        ),
                      ),
                      title: Text(
                        tab['title'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isSelected ? color : Colors.white,
                        ),
                      ),
                      subtitle: Text(
                        tab['subtitle'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      trailing: isSelected
                          ? Icon(
                              Icons.check_circle_rounded,
                              color: color,
                              size: 20,
                            )
                          : const Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: Colors.white30,
                              size: 14,
                            ),
                      onTap: () {
                        Navigator.pop(context);
                        _onTabSelected(index);
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}
