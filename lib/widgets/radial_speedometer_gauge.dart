import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class RadialSpeedometerGauge extends StatefulWidget {
  final double value; // 0 to 100 percentage
  final double maxValue; // Default 80 or 100
  final double size;
  final String unit;
  final Color activeColor;
  final Color? glowColor;

  const RadialSpeedometerGauge({
    super.key,
    required this.value,
    this.maxValue = 80,
    this.size = 250,
    this.unit = '%',
    this.activeColor = AppColors.alertRed,
    this.glowColor,
  });

  @override
  State<RadialSpeedometerGauge> createState() => _RadialSpeedometerGaugeState();
}

class _RadialSpeedometerGaugeState extends State<RadialSpeedometerGauge>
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
    _animation = Tween<double>(begin: 0, end: widget.value).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );
    _animController.forward();
  }

  @override
  void didUpdateWidget(covariant RadialSpeedometerGauge oldWidget) {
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
        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(widget.size, widget.size),
                painter: RadialGaugePainter(
                  currentValue: _animation.value,
                  maxValue: widget.maxValue,
                  activeColor: widget.activeColor,
                  glowColor: widget.glowColor ?? widget.activeColor,
                ),
              ),
              // Center Value Display
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${_animation.value.toInt()}${widget.unit}',
                    style: GoogleFonts.orbitron(
                      fontSize: widget.size * 0.18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class RadialGaugePainter extends CustomPainter {
  final double currentValue;
  final double maxValue;
  final Color activeColor;
  final Color glowColor;

  RadialGaugePainter({
    required this.currentValue,
    required this.maxValue,
    required this.activeColor,
    required this.glowColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Angles:
    // Full circle dial. 0 is at bottom-left (-225 deg / 135 deg) or bottom
    // Looking at the Figma:
    // 0 is at bottom (approx 90 deg / math.pi/2)
    // 20 is at left (180 deg / math.pi)
    // 40 is at top (270 deg / -math.pi/2)
    // 60 is at right (0 deg / 360 deg)
    // 80 is at bottom-right (approx 60-80 deg)
    // Start angle is at 0 (bottom: math.pi * 0.6) running clockwise to 80 (bottom right: math.pi * 0.4)
    const double startAngle = math.pi * 0.65; // ~117 degrees
    const double sweepTotalAngle = math.pi * 1.7; // ~306 degrees

    // 1. Outer Glow Rim
    final outerRimPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..color = const Color(0xFFFF5252).withValues(alpha: 0.85);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 6),
      startAngle,
      sweepTotalAngle,
      false,
      outerRimPaint,
    );

    // Subtle Outer Glow Halo
    final outerHaloPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8)
      ..color = glowColor.withValues(alpha: 0.28);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 6),
      startAngle,
      sweepTotalAngle,
      false,
      outerHaloPaint,
    );

    // 2. Dial Ticks around the circle
    final tickPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = const Color(0xFFFF5252).withValues(alpha: 0.7);

    final numTicks = 36;
    for (int i = 0; i <= numTicks; i++) {
      final t = i / numTicks;
      final angle = startAngle + (t * sweepTotalAngle);
      final rOuter = radius - 12;
      final rInner = (i % 6 == 0) ? radius - 24 : radius - 18;

      final p1 = Offset(center.dx + rOuter * math.cos(angle), center.dy + rOuter * math.sin(angle));
      final p2 = Offset(center.dx + rInner * math.cos(angle), center.dy + rInner * math.sin(angle));

      final pTick = tickPaint..strokeWidth = (i % 6 == 0) ? 2.2 : 1.2;
      canvas.drawLine(p1, p2, pTick);
    }

    // 3. Number Labels (0, 20, 40, 60, 80)
    final labelValues = [
      {'val': '0', 't': 0.0},
      {'val': '20', 't': 0.25},
      {'val': '40', 't': 0.50},
      {'val': '60', 't': 0.75},
      {'val': '80', 't': 1.0},
    ];

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    for (final item in labelValues) {
      final t = item['t'] as double;
      final text = item['val'] as String;
      final angle = startAngle + (t * sweepTotalAngle);
      final rLabel = radius - 36;
      final pos = Offset(center.dx + rLabel * math.cos(angle), center.dy + rLabel * math.sin(angle));

      final isPeak = text == '40';
      textPainter.text = TextSpan(
        text: text,
        style: GoogleFonts.inter(
          fontSize: size.width * 0.052,
          fontWeight: FontWeight.w700,
          color: isPeak ? AppColors.neonCyan : Colors.white,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(pos.dx - textPainter.width / 2, pos.dy - textPainter.height / 2));
    }

    // 4. Top Indicator Triangle at 40 (t = 0.5)
    final topAngle = startAngle + (0.50 * sweepTotalAngle);
    final topRadius = radius - 8;
    final triangleCenter = Offset(
      center.dx + topRadius * math.cos(topAngle),
      center.dy + topRadius * math.sin(topAngle),
    );

    final trianglePath = Path()
      ..moveTo(triangleCenter.dx - 7, triangleCenter.dy - 8)
      ..lineTo(triangleCenter.dx + 7, triangleCenter.dy - 8)
      ..lineTo(triangleCenter.dx, triangleCenter.dy + 4)
      ..close();

    final trianglePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.neonCyan;
    canvas.drawPath(trianglePath, trianglePaint);

    // 5. Inner Dial Background Circle with Deep Red Glow
    final innerCircleRadius = radius - 50;
    final innerBgPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF14191D),
          const Color(0xFF2A0D10),
          const Color(0xFF6B1A22).withValues(alpha: 0.7),
          const Color(0xFF180A0D),
        ],
        stops: const [0.0, 0.55, 0.85, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: innerCircleRadius));
    canvas.drawCircle(center, innerCircleRadius, innerBgPaint);

    // Inner rim stroke
    final innerRimPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = const Color(0xFFFF4848).withValues(alpha: 0.55);
    canvas.drawCircle(center, innerCircleRadius, innerRimPaint);

    // 6. Segmented Progress Arc (Orange -> Red Gradient)
    final progressFraction = (currentValue / 100.0).clamp(0.0, 1.0);
    final currentSweep = sweepTotalAngle * progressFraction;

    final progressBars = 32;
    final activeBars = (progressBars * progressFraction).ceil();

    final barPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 4.5;

    for (int i = 0; i < activeBars; i++) {
      final t = i / progressBars;
      final angle = startAngle + (t * sweepTotalAngle);
      final r1 = innerCircleRadius - 6;
      final r2 = innerCircleRadius - 22;

      final p1 = Offset(center.dx + r1 * math.cos(angle), center.dy + r1 * math.sin(angle));
      final p2 = Offset(center.dx + r2 * math.cos(angle), center.dy + r2 * math.sin(angle));

      // Color gradient from orange to red
      final barColor = Color.lerp(const Color(0xFFFF9500), const Color(0xFFFF3B30), t)!;
      barPaint.color = barColor;
      canvas.drawLine(p1, p2, barPaint);
    }

    // 7. Gauge Needle Pointer
    final needleAngle = startAngle + currentSweep;
    final needleLength = innerCircleRadius - 10;
    final needleTip = Offset(
      center.dx + needleLength * math.cos(needleAngle),
      center.dy + needleLength * math.sin(needleAngle),
    );

    // Needle stroke with glow
    final needlePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..color = Colors.white;

    final needleGlowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4)
      ..color = AppColors.neonCyan.withValues(alpha: 0.7);

    canvas.drawLine(center, needleTip, needleGlowPaint);
    canvas.drawLine(center, needleTip, needlePaint);

    // Center Pivot Hub
    final hubPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white;
    canvas.drawCircle(center, 7, hubPaint);

    final hubRingPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = const Color(0xFFFF4848);
    canvas.drawCircle(center, 9, hubRingPaint);
  }

  @override
  bool shouldRepaint(covariant RadialGaugePainter oldDelegate) {
    return oldDelegate.currentValue != currentValue ||
        oldDelegate.maxValue != maxValue ||
        oldDelegate.activeColor != activeColor;
  }
}
