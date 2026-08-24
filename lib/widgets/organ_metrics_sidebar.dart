import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_colors.dart';
import '../models/organ_data_model.dart';

enum HormoneOption {
  slc6a4Heart,
  dopamine,
  geneToHealth,
  genotypeWellness,
}

class OrganMetricsSidebar extends StatefulWidget {
  final OrganType? selectedOrgan;
  final HormoneOption? selectedHormoneOption;
  final bool isExpanded;
  final Map<OrganType, OrganDetailData> organDataMap;
  final Function(OrganType)? onOrganSelected;
  final Function(HormoneOption)? onHormoneOptionSelected;
  final VoidCallback onToggleExpand;
  final VoidCallback? onBloodMetricsTap;
  final VoidCallback? onHormoneTap;

  const OrganMetricsSidebar({
    super.key,
    this.selectedOrgan,
    this.selectedHormoneOption,
    required this.isExpanded,
    required this.organDataMap,
    this.onOrganSelected,
    this.onHormoneOptionSelected,
    required this.onToggleExpand,
    this.onBloodMetricsTap,
    this.onHormoneTap,
  });

  @override
  State<OrganMetricsSidebar> createState() => _OrganMetricsSidebarState();
}

class _OrganMetricsSidebarState extends State<OrganMetricsSidebar> {
  static const Color _sidebarBg = Color(0xFF262B30);
  static const Color _activeBg = Color(0xFF0C1014);

  late bool _isOrganMetricsOpen;
  late bool _isHormoneOpen;

  @override
  void initState() {
    super.initState();
    if (widget.selectedHormoneOption != null) {
      _isHormoneOpen = true;
      _isOrganMetricsOpen = false;
    } else {
      _isOrganMetricsOpen = true;
      _isHormoneOpen = false;
    }
  }

  @override
  void didUpdateWidget(covariant OrganMetricsSidebar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedHormoneOption != oldWidget.selectedHormoneOption &&
        widget.selectedHormoneOption != null) {
      _isHormoneOpen = true;
    }
    if (widget.selectedOrgan != oldWidget.selectedOrgan &&
        widget.selectedOrgan != null) {
      _isOrganMetricsOpen = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = widget.isExpanded ? 220.0 : 62.0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOutCubic,
      width: width,
      decoration: BoxDecoration(
        color: _sidebarBg,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          bottomLeft: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 24,
            offset: const Offset(-4, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          bottomLeft: Radius.circular(28),
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: SizedBox(
            width: width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 12),

                // 1. Organ Metrics Accordion Header (Pill Button with Dropdown Arrow)
                _buildAccordionHeader(
                  title: 'Organ Metrics',
                  isOpen: _isOrganMetricsOpen,
                  onToggle: () {
                    setState(() {
                      _isOrganMetricsOpen = !_isOrganMetricsOpen;
                    });
                  },
                ),

                // Organ List (when expanded)
                if (_isOrganMetricsOpen && widget.isExpanded) ...[
                  const SizedBox(height: 6),
                  ...OrganType.values.map((organType) {
                    final organData = widget.organDataMap[organType]!;
                    final isSelected = widget.selectedOrgan == organType;

                    if (isSelected && widget.isExpanded) {
                      return _buildActiveOrganItem(organData, organType);
                    } else {
                      return _buildInactiveOrganItem(
                        organData,
                        organType,
                        isSelected,
                      );
                    }
                  }),
                  const SizedBox(height: 10),
                ],

                const SizedBox(height: 6),

                // 2. Blood Metrics Header (Pill Button)
                _buildBloodMetricsPill(),

                const SizedBox(height: 6),

                // 3. Hormone Accordion Header (Pill Button with Dropdown Arrow)
                _buildAccordionHeader(
                  title: 'Hormone',
                  isOpen: _isHormoneOpen,
                  onToggle: () {
                    setState(() {
                      _isHormoneOpen = !_isHormoneOpen;
                    });
                  },
                ),

                // Hormone Options List (when expanded - Clean typography, NO images)
                if (_isHormoneOpen && widget.isExpanded) ...[
                  const SizedBox(height: 6),
                  _buildHormoneOptionItem(
                    title: 'SLC6A4 Heart Score',
                    option: HormoneOption.slc6a4Heart,
                  ),
                  _buildHormoneOptionItem(
                    title: 'Dopamine Hormone',
                    option: HormoneOption.dopamine,
                  ),
                  _buildHormoneOptionItem(
                    title: 'Gene to Health',
                    option: HormoneOption.geneToHealth,
                  ),
                  _buildHormoneOptionItem(
                    title: 'Genotype Wellness',
                    option: HormoneOption.genotypeWellness,
                  ),
                  const SizedBox(height: 12),
                ],

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Header pill widget matching screenshot: Rounded dark container + Title + AppAssets.dropDownArrow with rotation
  Widget _buildAccordionHeader({
    required String title,
    required bool isOpen,
    required VoidCallback onToggle,
  }) {
    return GestureDetector(
      onTap: onToggle,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF14191E),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFF2C3842), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.35),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (widget.isExpanded)
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.orbitron(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.4,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            else
              const SizedBox.shrink(),
            AnimatedRotation(
              turns: isOpen ? 0.5 : 0.0,
              duration: const Duration(milliseconds: 250),
              child: Image.asset(
                AppAssets.dropDownArrow,
                width: 24,
                height: 24,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Icon(
                  isOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  size: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Blood Metrics pill widget matching screenshot
  Widget _buildBloodMetricsPill() {
    return GestureDetector(
      onTap: widget.onBloodMetricsTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF14191E),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFF2C3842), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.35),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            'Blood Metrics',
            style: GoogleFonts.orbitron(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0.4,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  /// Active organ item with smooth concave inverted corner notch (top & bottom)
  Widget _buildActiveOrganItem(OrganDetailData organData, OrganType organType) {
    const double notchRadius = 18.0;
    const double leftGap = 6.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Inverted Corner Cutout
        Padding(
          padding: const EdgeInsets.only(left: leftGap),
          child: CustomPaint(
            size: const Size(double.infinity, notchRadius),
            painter: const _InvertedCornerPainter(
              color: _sidebarBg,
              isTop: true,
            ),
          ),
        ),

        // Active Organ Row with LEFT-SIDE CONCAVE CURVE
        GestureDetector(
          onTap: () => widget.onOrganSelected?.call(organType),
          behavior: HitTestBehavior.opaque,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: leftGap),
                child: ClipPath(
                  clipper: const _ActiveItemLeftCurveClipper(
                    curveRadius: notchRadius,
                  ),
                  child: Container(color: _activeBg, height: 56),
                ),
              ),
              SizedBox(
                height: 56,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 44,
                        height: 44,
                        child: Image.asset(
                          organData.image3D.isNotEmpty
                              ? organData.image3D
                              : organData.iconPath,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(
                                organData.iconPath,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      Icons.favorite,
                                      color: AppColors.alertRed,
                                      size: 26,
                                    ),
                              ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          organData.name,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.3,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Bottom Inverted Corner Cutout
        Padding(
          padding: const EdgeInsets.only(left: leftGap),
          child: CustomPaint(
            size: const Size(double.infinity, notchRadius),
            painter: const _InvertedCornerPainter(
              color: _sidebarBg,
              isTop: false,
            ),
          ),
        ),
      ],
    );
  }

  /// Inactive organ item
  Widget _buildInactiveOrganItem(
    OrganDetailData organData,
    OrganType organType,
    bool isSelectedCollapsed,
  ) {
    return GestureDetector(
      onTap: () => widget.onOrganSelected?.call(organType),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: isSelectedCollapsed
            ? BoxDecoration(
                color: _activeBg,
                borderRadius: BorderRadius.circular(16),
              )
            : null,
        child: Row(
          children: [
            SizedBox(
              width: 38,
              height: 38,
              child: Image.asset(
                organData.image3D.isNotEmpty
                    ? organData.image3D
                    : organData.iconPath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Image.asset(
                  organData.iconPath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.healing,
                    color: Colors.white70,
                    size: 22,
                  ),
                ),
              ),
            ),
            if (widget.isExpanded) ...[
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  organData.name,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Hormone Option item (NO image, with Figma active tab curve when selected)
  Widget _buildHormoneOptionItem({
    required String title,
    required HormoneOption option,
  }) {
    final isSelected = widget.selectedHormoneOption == option;

    if (isSelected && widget.isExpanded) {
      const double notchRadius = 18.0;
      const double leftGap = 6.0;

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Inverted Corner Cutout
          Padding(
            padding: const EdgeInsets.only(left: leftGap),
            child: CustomPaint(
              size: const Size(double.infinity, notchRadius),
              painter: const _InvertedCornerPainter(
                color: _sidebarBg,
                isTop: true,
              ),
            ),
          ),

          // Active Hormone Option Row
          GestureDetector(
            onTap: () => widget.onHormoneOptionSelected?.call(option),
            behavior: HitTestBehavior.opaque,
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: leftGap),
                  child: ClipPath(
                    clipper: const _ActiveItemLeftCurveClipper(
                      curveRadius: notchRadius,
                    ),
                    child: Container(color: _activeBg, height: 50),
                  ),
                ),
                SizedBox(
                  height: 50,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.3,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom Inverted Corner Cutout
          Padding(
            padding: const EdgeInsets.only(left: leftGap),
            child: CustomPaint(
              size: const Size(double.infinity, notchRadius),
              painter: const _InvertedCornerPainter(
                color: _sidebarBg,
                isTop: false,
              ),
            ),
          ),
        ],
      );
    }

    // Inactive Hormone Option
    return GestureDetector(
      onTap: () => widget.onHormoneOptionSelected?.call(option),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom painter for smooth concave inverted rounded corners (tab cutout effect)
class _InvertedCornerPainter extends CustomPainter {
  final Color color;
  final bool isTop;

  const _InvertedCornerPainter({required this.color, required this.isTop});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final r = size.height;

    if (isTop) {
      path.moveTo(0, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width, size.height);
      path.lineTo(r, size.height);
      path.arcToPoint(
        const Offset(0, 0),
        radius: Radius.circular(r),
        clockwise: false,
      );
      path.close();
    } else {
      path.moveTo(r, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
      path.arcToPoint(
        Offset(r, 0),
        radius: Radius.circular(r),
        clockwise: false,
      );
      path.close();
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _InvertedCornerPainter oldDelegate) =>
      color != oldDelegate.color || isTop != oldDelegate.isTop;
}

/// Custom clipper for the active item's dark background with concave curve on the left.
class _ActiveItemLeftCurveClipper extends CustomClipper<Path> {
  final double curveRadius;

  const _ActiveItemLeftCurveClipper({this.curveRadius = 18.0});

  @override
  Path getClip(Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;
    final r = curveRadius;

    path.moveTo(0, r);
    path.arcToPoint(
      Offset(r, 0),
      radius: Radius.circular(r),
      clockwise: true,
    );
    path.lineTo(w, 0);
    path.lineTo(w, h);
    path.lineTo(r, h);
    path.arcToPoint(
      Offset(0, h - r),
      radius: Radius.circular(r),
      clockwise: true,
    );
    path.lineTo(0, r);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant _ActiveItemLeftCurveClipper oldClipper) =>
      curveRadius != oldClipper.curveRadius;
}
