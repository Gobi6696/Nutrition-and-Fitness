import 'package:flutter/material.dart';

class GlowingHorizonArc extends StatelessWidget {
  final double height;
  final Color leftColor;
  final Color centerColor;
  final Color rightColor;

  const GlowingHorizonArc({
    super.key,
    this.height = 36,
    this.leftColor = const Color(0xFFFF8A00),
    this.centerColor = const Color(0xFFFFC700),
    this.rightColor = const Color(0xFF00E599),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: CustomPaint(
        painter: _HorizonArcPainter(
          leftColor: leftColor,
          centerColor: centerColor,
          rightColor: rightColor,
        ),
      ),
    );
  }
}

class _HorizonArcPainter extends CustomPainter {
  final Color leftColor;
  final Color centerColor;
  final Color rightColor;

  _HorizonArcPainter({
    required this.leftColor,
    required this.centerColor,
    required this.rightColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(0, h)
      ..quadraticBezierTo(w / 2, -h * 0.2, w, h);

    final rect = Rect.fromLTWH(0, 0, w, h);

    // 1. Wide Ambient Glow Aura
    final auraPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12)
      ..shader = LinearGradient(
        colors: [
          leftColor.withValues(alpha: 0.0),
          leftColor.withValues(alpha: 0.35),
          centerColor.withValues(alpha: 0.5),
          rightColor.withValues(alpha: 0.35),
          rightColor.withValues(alpha: 0.0),
        ],
        stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
      ).createShader(rect);
    canvas.drawPath(path, auraPaint);

    // 2. Focused Core Neon Glow
    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4)
      ..shader = LinearGradient(
        colors: [
          leftColor.withValues(alpha: 0.0),
          leftColor.withValues(alpha: 0.8),
          centerColor,
          rightColor.withValues(alpha: 0.8),
          rightColor.withValues(alpha: 0.0),
        ],
        stops: const [0.0, 0.2, 0.5, 0.8, 1.0],
      ).createShader(rect);
    canvas.drawPath(path, glowPaint);

    // 3. Ultra Sharp Center Line
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..shader = LinearGradient(
        colors: [
          leftColor.withValues(alpha: 0.0),
          leftColor,
          centerColor,
          rightColor,
          rightColor.withValues(alpha: 0.0),
        ],
        stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
      ).createShader(rect);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant _HorizonArcPainter oldDelegate) {
    return oldDelegate.leftColor != leftColor ||
        oldDelegate.centerColor != centerColor ||
        oldDelegate.rightColor != rightColor;
  }
}
