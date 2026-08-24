import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyPageSidebarItem {
  final String title;

  const MyPageSidebarItem({required this.title});
}

class MyPageSidebar extends StatelessWidget {
  final bool isOpen;
  final int selectedIndex;
  final Function(int) onItemSelected;
  final VoidCallback onClose;

  const MyPageSidebar({
    super.key,
    required this.isOpen,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.onClose,
  });

  static const Color _sidebarBg = Color(0xFF262B30);
  static const Color _activeBg = Color(0xFF0C1014);

  static const List<MyPageSidebarItem> items = [
    MyPageSidebarItem(title: 'SLC6A4 Heart Score'),
    MyPageSidebarItem(title: 'Dopamine Hormone'),
    MyPageSidebarItem(title: 'Gene to Health'),
    MyPageSidebarItem(title: 'Blood Health'),
    MyPageSidebarItem(title: 'Genotype Wellness'),
  ];

  @override
  Widget build(BuildContext context) {
    const double sidebarWidth = 225.0;

    return Stack(
      children: [
        // Backdrop overlay (tappable to close)
        if (isOpen)
          Positioned.fill(
            child: GestureDetector(
              onTap: onClose,
              behavior: HitTestBehavior.opaque,
              child: Container(color: Colors.black.withValues(alpha: 0.45)),
            ),
          ),

        // Animated Sliding Sidebar Panel from right
        AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutCubic,
          top: MediaQuery.of(context).padding.top + 55,
          bottom: 24,
          right: isOpen ? 0 : -sidebarWidth - 30,
          width: sidebarWidth,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: isOpen ? 1.0 : 0.0,
            child: Container(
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
                    width: sidebarWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header: "My Page Sections" + Circular Arrow Toggle Button
                        _buildHeader(),

                        const SizedBox(height: 6),

                        // Section List with Figma Inverted Corner Cutout (Text-only, no icons)
                        ...List.generate(items.length, (index) {
                          final item = items[index];
                          final isSelected = index == selectedIndex;

                          if (isSelected) {
                            return _buildActiveItem(item, index);
                          } else {
                            return _buildInactiveItem(item, index);
                          }
                        }),

                        const SizedBox(height: 18),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Header widget matching Figma: "My Page Sections" + circular dark button with upward/close arrow
  Widget _buildHeader() {
    return GestureDetector(
      onTap: onClose,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'My Page Sections',
                style: GoogleFonts.orbitron(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.6,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // Circular toggle button with upward arrow
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF15191D),
                border: Border.all(color: const Color(0xFF38434B), width: 1.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.keyboard_arrow_up,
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

  /// Active item with smooth concave inverted corner notch (top & bottom)
  /// and a LEFT-SIDE concave curve on the dark active area (Figma tab shape).
  Widget _buildActiveItem(MyPageSidebarItem item, int index) {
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
            painter: _InvertedCornerPainter(color: _sidebarBg, isTop: true),
          ),
        ),

        // Active Row with LEFT-SIDE CONCAVE CURVE (Text only, no icons)
        GestureDetector(
          onTap: () {
            onItemSelected(index);
            onClose();
          },
          behavior: HitTestBehavior.opaque,
          child: Stack(
            children: [
              // Dark background with leftGap margin + left concave curve
              Padding(
                padding: const EdgeInsets.only(left: leftGap),
                child: ClipPath(
                  clipper: _ActiveItemLeftCurveClipper(
                    curveRadius: notchRadius,
                  ),
                  child: Container(color: _activeBg, height: 54),
                ),
              ),
              // Text-only content row
              SizedBox(
                height: 54,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: GoogleFonts.inter(
                            fontSize: 14.5,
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
            painter: _InvertedCornerPainter(color: _sidebarBg, isTop: false),
          ),
        ),
      ],
    );
  }

  /// Inactive item (clean text-only on grey background)
  Widget _buildInactiveItem(MyPageSidebarItem item, int index) {
    return GestureDetector(
      onTap: () {
        onItemSelected(index);
        onClose();
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            Expanded(
              child: Text(
                item.title,
                style: GoogleFonts.inter(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withValues(alpha: 0.9),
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

/// Custom clipper for the active item's dark background.
/// Creates a concave inward curve on the LEFT edge, giving the active item
/// a distinctive "tab" or "cut" shape matching the Figma design.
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

    // Concave inward arc at TOP-LEFT
    path.arcToPoint(Offset(r, 0), radius: Radius.circular(r), clockwise: true);

    // Top edge to top-right
    path.lineTo(w, 0);

    // Right edge straight down
    path.lineTo(w, h);

    // Bottom edge to bottom-left concave start
    path.lineTo(r, h);

    // Concave inward arc at BOTTOM-LEFT
    path.arcToPoint(
      Offset(0, h - r),
      radius: Radius.circular(r),
      clockwise: true,
    );

    // Left edge back up
    path.lineTo(0, r);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant _ActiveItemLeftCurveClipper oldClipper) =>
      curveRadius != oldClipper.curveRadius;
}
