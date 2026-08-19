import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_colors.dart';

class HolographicPedestal extends StatefulWidget {
  final double width;
  final double height;
  final Color primaryColor;
  final Color secondaryColor;

  const HolographicPedestal({
    super.key,
    this.width = 250,
    this.height = 110,
    this.primaryColor = AppColors.neonCyan,
    this.secondaryColor = AppColors.electricBlue,
  });

  @override
  State<HolographicPedestal> createState() => _HolographicPedestalState();
}

class _HolographicPedestalState extends State<HolographicPedestal>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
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
        final pulse = 0.80 + (_controller.value * 0.20);
        return SizedBox(
          width: widget.width,
          height: widget.height,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              // 1. Upward holographic light projection cone
              Positioned(
                top: 0,
                left: widget.width * 0.18,
                right: widget.width * 0.18,
                bottom: widget.height * 0.48,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        widget.primaryColor.withValues(alpha: 0.22 * pulse),
                        widget.primaryColor.withValues(alpha: 0.07 * pulse),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.55, 1.0],
                    ),
                  ),
                ),
              ),

              // 2. Outer ambient blue/cyan glow aura underneath the disc
              Positioned(
                bottom: 0,
                child: Container(
                  width: widget.width,
                  height: widget.height * 0.60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: widget.primaryColor.withValues(
                          alpha: 0.50 * pulse,
                        ),
                        blurRadius: 44,
                        spreadRadius: 10,
                      ),
                      BoxShadow(
                        color: const Color(
                          0xFF004DFF,
                        ).withValues(alpha: 0.30 * pulse),
                        blurRadius: 60,
                        spreadRadius: 16,
                      ),
                    ],
                  ),
                ),
              ),

              // 3. Holographic Rotator Disc (rotator.png full asset)
              Positioned.fill(
                child: Image.asset(AppAssets.rotator, fit: BoxFit.contain),
              ),

              // 4. Glowing energy dome flare at the disc center (breathing)
              Positioned(
                bottom: widget.height * 0.38,
                child: Container(
                  width: widget.width * 0.30,
                  height: widget.height * 0.26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withValues(alpha: 0.70 * pulse),
                        widget.primaryColor.withValues(alpha: 0.40 * pulse),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.40, 1.0],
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
}

class HolographicPedestalPainter extends CustomPainter {
  final double rotation;
  final Color primaryColor;
  final Color secondaryColor;

  HolographicPedestalPainter({
    required this.rotation,
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.62);
    final maxRadiusX = size.width * 0.48;
    final maxRadiusY = size.height * 0.32;

    // 1. Ambient Hologram Projection Glow (Vertical Cone)
    final projectionPath = Path()
      ..moveTo(center.dx - maxRadiusX * 0.7, center.dy)
      ..lineTo(center.dx - maxRadiusX * 0.2, 0)
      ..lineTo(center.dx + maxRadiusX * 0.2, 0)
      ..lineTo(center.dx + maxRadiusX * 0.7, center.dy)
      ..close();

    final projectionPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [
          primaryColor.withValues(alpha: 0.18),
          secondaryColor.withValues(alpha: 0.05),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(projectionPath, projectionPaint);

    // 2. Base Pedestal Stepped Ellipses
    // Layer 1: Bottom base disk
    final baseRect1 = Rect.fromCenter(
      center: Offset(center.dx, center.dy + 8),
      width: maxRadiusX * 2,
      height: maxRadiusY * 2,
    );
    final basePaint1 = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF0F385A),
          const Color(0xFF0A2238),
          const Color(0xFF05121E),
        ],
      ).createShader(baseRect1);
    canvas.drawOval(baseRect1, basePaint1);

    // Layer 2: Main Podium Disk
    final baseRect2 = Rect.fromCenter(
      center: center,
      width: maxRadiusX * 1.9,
      height: maxRadiusY * 1.9,
    );
    final basePaint2 = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF1E6BA8),
          const Color(0xFF0E3E66),
          const Color(0xFF071E33),
        ],
      ).createShader(baseRect2);
    canvas.drawOval(baseRect2, basePaint2);

    // 3. Cybernetic Glowing Concentric Rings
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = primaryColor.withValues(alpha: 0.85);

    // Outer glow ring
    canvas.drawOval(
      Rect.fromCenter(
        center: center,
        width: maxRadiusX * 1.85,
        height: maxRadiusY * 1.85,
      ),
      ringPaint,
    );

    // 4. Outer Segmented Tech Ring (Rotating ticks)
    final tickPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..color = primaryColor.withValues(alpha: 0.9);

    final numSegments = 24;
    for (int i = 0; i < numSegments; i++) {
      final angle = (i * (2 * math.pi / numSegments)) + rotation;
      final rx = maxRadiusX * 1.72;
      final ry = maxRadiusY * 1.72;
      final x1 = center.dx + rx * math.cos(angle);
      final y1 = center.dy + ry * math.sin(angle);
      final x2 = center.dx + (rx - 8) * math.cos(angle);
      final y2 = center.dy + (ry - 4) * math.sin(angle);

      // Draw dashed segments
      if (i % 2 == 0) {
        canvas.drawLine(Offset(x1, y1), Offset(x2, y2), tickPaint);
      }
    }

    // 5. Inner Blue Glowing Disc
    final innerRect1 = Rect.fromCenter(
      center: center,
      width: maxRadiusX * 1.4,
      height: maxRadiusY * 1.4,
    );
    final innerPaint1 = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF00B4D8).withValues(alpha: 0.8),
          const Color(0xFF0077B6).withValues(alpha: 0.5),
          Colors.transparent,
        ],
      ).createShader(innerRect1);
    canvas.drawOval(innerRect1, innerPaint1);

    // 5b. Amber Energy Accent Ring (as in Figma design)
    final amberRingPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..color = const Color(0xFFFFB703).withValues(alpha: 0.85);
    canvas.drawOval(
      Rect.fromCenter(
        center: center,
        width: maxRadiusX * 1.15,
        height: maxRadiusY * 1.15,
      ),
      amberRingPaint,
    );

    // 6. Central Elevated Luminous Disc
    final centerCoreRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy - 2),
      width: maxRadiusX * 0.85,
      height: maxRadiusY * 0.85,
    );
    final centerCorePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFE0FAFF).withValues(alpha: 0.85),
          const Color(0xFF48CAE4).withValues(alpha: 0.75),
          const Color(0xFF0077B6).withValues(alpha: 0.4),
        ],
      ).createShader(centerCoreRect);
    canvas.drawOval(centerCoreRect, centerCorePaint);

    // Top Rim highlight
    final topRimPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..color = const Color(0xFF90E0EF).withValues(alpha: 0.9);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy - 2),
        width: maxRadiusX * 0.85,
        height: maxRadiusY * 0.85,
      ),
      topRimPaint,
    );
  }

  @override
  bool shouldRepaint(covariant HolographicPedestalPainter oldDelegate) {
    return oldDelegate.rotation != rotation ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.secondaryColor != secondaryColor;
  }
}
