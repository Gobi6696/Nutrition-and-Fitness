import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class SemiCircleRangeGauge extends StatefulWidget {
  final double value;
  final double minValue;
  final double maxValue;
  final double size;
  final String statusLabel;

  const SemiCircleRangeGauge({
    super.key,
    required this.value,
    this.minValue = 0,
    this.maxValue = 100,
    this.size = 280,
    this.statusLabel = 'Moderate 36.7',
  });

  @override
  State<SemiCircleRangeGauge> createState() => _SemiCircleRangeGaugeState();
}

class _SemiCircleRangeGaugeState extends State<SemiCircleRangeGauge>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _animation = Tween<double>(begin: widget.minValue, end: widget.value).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );
    _animController.forward();
  }

  @override
  void didUpdateWidget(covariant SemiCircleRangeGauge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _animation = Tween<double>(begin: _animation.value, end: widget.value).animate(
        CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
      );
      _animController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: widget.size,
              height: widget.size * 0.58,
              child: CustomPaint(
                size: Size(widget.size, widget.size * 0.58),
                painter: SemiCircleGaugePainter(
                  currentValue: _animation.value,
                  minValue: widget.minValue,
                  maxValue: widget.maxValue,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Status Highlight Badge (e.g. Moderate 36.7)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF14191D),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.warningYellow, width: 1.8),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.warningYellow.withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                widget.statusLabel,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.warningYellow,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class SemiCircleGaugePainter extends CustomPainter {
  final double currentValue;
  final double minValue;
  final double maxValue;

  SemiCircleGaugePainter({
    required this.currentValue,
    required this.minValue,
    required this.maxValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.95);
    final radius = size.width * 0.44;

    // Semi-circle runs from math.pi (180 deg, left) to 0 (0 deg, right)
    const double startAngle = math.pi;
    const double sweepAngle = math.pi;

    // Background Glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF6B5808).withValues(alpha: 0.35),
          const Color(0xFF332A04).withValues(alpha: 0.15),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 1.1));
    canvas.drawCircle(center, radius * 1.1, glowPaint);

    // 6 Zones matching Figma
    final zones = [
      {'name': 'VERY LOW', 'color': const Color(0xFFFF5252), 'labelPos': 0.08},
      {'name': 'LOW', 'color': const Color(0xFFFF7A66), 'labelPos': 0.24},
      {'name': 'MODERATE', 'color': const Color(0xFFFFD000), 'labelPos': 0.40},
      {'name': 'OPTIAL', 'color': const Color(0xFFCCFF00), 'labelPos': 0.60},
      {'name': 'HIGH', 'color': const Color(0xFF66E035), 'labelPos': 0.78},
      {'name': 'VERY HIGH', 'color': const Color(0xFF00B050), 'labelPos': 0.93},
    ];

    final zoneSweep = sweepAngle / zones.length;
    final arcWidth = 24.0;
    final arcRect = Rect.fromCircle(center: center, radius: radius);

    final zonePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = arcWidth;

    final dividerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = Colors.black.withValues(alpha: 0.8);

    // Draw Zones
    for (int i = 0; i < zones.length; i++) {
      final angle = startAngle + (i * zoneSweep);
      final color = zones[i]['color'] as Color;

      zonePaint.color = color;
      canvas.drawArc(arcRect, angle, zoneSweep, false, zonePaint);

      // Draw separator line
      if (i > 0) {
        final sepAngle = angle;
        final p1 = Offset(center.dx + (radius - arcWidth / 2) * math.cos(sepAngle), center.dy + (radius - arcWidth / 2) * math.sin(sepAngle));
        final p2 = Offset(center.dx + (radius + arcWidth / 2) * math.cos(sepAngle), center.dy + (radius + arcWidth / 2) * math.sin(sepAngle));
        canvas.drawLine(p1, p2, dividerPaint);
      }
    }

    // Outer border arc
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = Colors.white.withValues(alpha: 0.25);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius + arcWidth / 2),
      startAngle,
      sweepAngle,
      false,
      borderPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - arcWidth / 2),
      startAngle,
      sweepAngle,
      false,
      borderPaint,
    );

    // Text labels around arc
    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    for (int i = 0; i < zones.length; i++) {
      final label = zones[i]['name'] as String;
      final labelAngle = startAngle + ((i + 0.5) * zoneSweep);
      final rLabel = radius + 22;

      final lx = center.dx + rLabel * math.cos(labelAngle);
      final ly = center.dy + rLabel * math.sin(labelAngle);

      textPainter.text = TextSpan(
        text: label,
        style: GoogleFonts.inter(
          fontSize: 9.5,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(lx - textPainter.width / 2, ly - textPainter.height / 2));
    }

    // Needle Pointer
    // Map value (0-100) to angle (math.pi -> 0)
    // 36.7 maps to Moderate (~0.37 * pi from left)
    final fraction = ((currentValue - minValue) / (maxValue - minValue)).clamp(0.0, 1.0);
    final needleAngle = startAngle + (fraction * sweepAngle);
    final needleLen = radius - 8;

    final needleTip = Offset(
      center.dx + needleLen * math.cos(needleAngle),
      center.dy + needleLen * math.sin(needleAngle),
    );

    final needlePath = Path();
    final perpAngle = needleAngle + math.pi / 2;
    const baseW = 5.0;

    needlePath.moveTo(center.dx + baseW * math.cos(perpAngle), center.dy + baseW * math.sin(perpAngle));
    needlePath.lineTo(needleTip.dx, needleTip.dy);
    needlePath.lineTo(center.dx - baseW * math.cos(perpAngle), center.dy - baseW * math.sin(perpAngle));
    needlePath.close();

    final needlePaint = Paint()
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        colors: [
          Colors.white,
          const Color(0xFFD4D4D4),
          const Color(0xFF9E9E9E),
        ],
      ).createShader(Rect.fromPoints(center, needleTip));
    canvas.drawPath(needlePath, needlePaint);

    // Center Pivot Hub
    final hubPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white;
    canvas.drawCircle(center, 10, hubPaint);

    final hubBorderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..color = const Color(0xFF2B3338);
    canvas.drawCircle(center, 12, hubBorderPaint);
  }

  @override
  bool shouldRepaint(covariant SemiCircleGaugePainter oldDelegate) {
    return oldDelegate.currentValue != currentValue ||
        oldDelegate.minValue != minValue ||
        oldDelegate.maxValue != maxValue;
  }
}
