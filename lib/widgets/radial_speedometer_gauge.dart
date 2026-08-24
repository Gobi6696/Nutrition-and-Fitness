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
  final double? valueFontSize;
  final TextStyle? valueTextStyle;

  const RadialSpeedometerGauge({
    super.key,
    required this.value,
    this.maxValue = 80,
    this.size = 250,
    this.unit = '%',
    this.activeColor = AppColors.alertRed,
    this.glowColor,
    this.valueFontSize,
    this.valueTextStyle,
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
      _animation = Tween<double>(begin: _animation.value, end: widget.value)
          .animate(
            CurvedAnimation(
              parent: _animController,
              curve: Curves.easeOutCubic,
            ),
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
              // Center Value Display (Normal bold style, reduced font size matching user image)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${_animation.value.toInt()}${widget.unit}',
                    style:
                        widget.valueTextStyle ??
                        GoogleFonts.inter(
                          fontSize:
                              widget.valueFontSize ?? (widget.size * 0.115),
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.5,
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
    const double startAngle = math.pi * 0.65; // ~117 degrees
    const double sweepTotalAngle = math.pi * 1.7; // ~306 degrees

    // 1. Outer Circle Rim Radius
    final outerRimRadius = radius - 8;

    // Outer Background Glow
    final outerGlowPaint = Paint()
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 28)
      ..color = activeColor.withValues(alpha: 0.15);
    canvas.drawCircle(center, outerRimRadius - 6, outerGlowPaint);

    // 2. Inner Circle Radius (Creates a clean 28-30px GAP between Outer and Inner circles)
    final innerCircleRadius = outerRimRadius - 28;

    // Inner Metallic Gradient Background
    final List<Color> dialColors = activeColor == AppColors.alertRed
        ? [
            const Color(0xFF161A1E),
            const Color(0xFF380E12),
            const Color(0xFF881924).withValues(alpha: 0.85),
            const Color(0xFF1E070A),
          ]
        : (activeColor == AppColors.warningYellow ||
              activeColor == const Color(0xFFFFC700))
        ? [
            const Color(0xFF161A1E),
            const Color(0xFF382C0E),
            const Color(0xFF886A19).withValues(alpha: 0.85),
            const Color(0xFF1E1807),
          ]
        : activeColor == AppColors.neonGreen
        ? [
            const Color(0xFF101B15),
            const Color(0xFF0D291E),
            const Color(0xFF0A4732).withValues(alpha: 0.85),
            const Color(0xFF05160E),
          ]
        : [
            const Color(0xFF12181C),
            const Color(0xFF0C2B22),
            const Color(0xFF0F664C).withValues(alpha: 0.85),
            const Color(0xFF071813),
          ];

    final innerBgPaint = Paint()
      ..shader =
          RadialGradient(
            colors: dialColors,
            stops: const [0.0, 0.45, 0.85, 1.0],
          ).createShader(
            Rect.fromCircle(center: center, radius: innerCircleRadius),
          );
    canvas.drawCircle(center, innerCircleRadius, innerBgPaint);

    // Inner Circle Stroke (Inner Ring Border)
    final innerRimPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = activeColor.withValues(alpha: 0.65);
    canvas.drawCircle(center, innerCircleRadius, innerRimPaint);

    // 3. Outer Circle Arc Stroke & Glow Halo (Outer Ring Border)
    final outerRimPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..color = activeColor.withValues(alpha: 0.85);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRimRadius),
      startAngle,
      sweepTotalAngle,
      false,
      outerRimPaint,
    );

    final outerHaloPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10)
      ..color = glowColor.withValues(alpha: 0.35);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRimRadius),
      startAngle,
      sweepTotalAngle,
      false,
      outerHaloPaint,
    );

    // 4. Dial Ticks inside the gap between outer and inner circle
    final tickPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = activeColor.withValues(alpha: 0.55);

    final numTicks = 36;
    for (int i = 0; i <= numTicks; i++) {
      // Don't draw ticks right under the numbers (every 9 ticks)
      if (i % 9 == 0) continue;

      final t = i / numTicks;
      final angle = startAngle + (t * sweepTotalAngle);
      final rOuter = outerRimRadius - 2;
      final rInner = outerRimRadius - 8;

      final p1 = Offset(
        center.dx + rOuter * math.cos(angle),
        center.dy + rOuter * math.sin(angle),
      );
      final p2 = Offset(
        center.dx + rInner * math.cos(angle),
        center.dy + rInner * math.sin(angle),
      );

      canvas.drawLine(p1, p2, tickPaint);
    }

    // 5. Top Indicator Triangle at 50%
    final topAngle = startAngle + (0.50 * sweepTotalAngle);
    final topRadius = outerRimRadius - 2;
    final triangleCenter = Offset(
      center.dx + topRadius * math.cos(topAngle),
      center.dy + topRadius * math.sin(topAngle),
    );

    final trianglePath = Path()
      ..moveTo(triangleCenter.dx - 5, triangleCenter.dy - 5)
      ..lineTo(triangleCenter.dx + 5, triangleCenter.dy - 5)
      ..lineTo(triangleCenter.dx, triangleCenter.dy + 3)
      ..close();

    final trianglePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = activeColor;
    canvas.drawPath(trianglePath, trianglePaint);

    // 6. Segmented Progress Arc (Inside Inner Circle)
    final progressFraction = (currentValue / maxValue).clamp(0.0, 1.0);
    final currentSweep = sweepTotalAngle * progressFraction;

    final progressBars = 36;
    final activeBars = (progressBars * progressFraction).ceil();

    final barPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 4.2;

    for (int i = 0; i < activeBars; i++) {
      final t = i / progressBars;
      final angle = startAngle + (t * sweepTotalAngle);
      final r1 = innerCircleRadius - 4;
      final r2 = innerCircleRadius - 16;

      final p1 = Offset(
        center.dx + r1 * math.cos(angle),
        center.dy + r1 * math.sin(angle),
      );
      final p2 = Offset(
        center.dx + r2 * math.cos(angle),
        center.dy + r2 * math.sin(angle),
      );

      // Color gradient based on theme
      final Color barColor;
      if (activeColor == AppColors.neonGreen) {
        barColor = Color.lerp(
          const Color(0xFF00E599),
          const Color(0xFF4ADE80),
          t,
        )!;
      } else if (activeColor == AppColors.neonCyan) {
        barColor = Color.lerp(
          const Color(0xFF00C8FF),
          const Color(0xFF2DD4BF),
          t,
        )!;
      } else if (activeColor == const Color(0xFFFFC700) ||
          activeColor == AppColors.warningYellow) {
        barColor = Color.lerp(
          const Color(0xFFFFD700),
          const Color(0xFFFF9500),
          t,
        )!;
      } else {
        barColor = Color.lerp(
          const Color(0xFFFF9500),
          const Color(0xFFFF3B30),
          t,
        )!;
      }
      barPaint.color = barColor;
      canvas.drawLine(p1, p2, barPaint);
    }

    // 7. Gauge Needle Pointer
    final needleAngle = startAngle + currentSweep;
    final needleStart = Offset(
      center.dx + (innerCircleRadius * 0.46) * math.cos(needleAngle),
      center.dy + (innerCircleRadius * 0.46) * math.sin(needleAngle),
    );
    final needleTip = Offset(
      center.dx + (innerCircleRadius - 6) * math.cos(needleAngle),
      center.dy + (innerCircleRadius - 6) * math.sin(needleAngle),
    );

    final needlePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..color = Colors.white;

    final needleGlowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4)
      ..color = activeColor.withValues(alpha: 0.75);

    canvas.drawLine(needleStart, needleTip, needleGlowPaint);
    canvas.drawLine(needleStart, needleTip, needlePaint);

    // 8. Meter Values (0, 20, 40, 60, 80) PLACED EXACTLY IN THE GAP BETWEEN OUTER & INNER CIRCLE
    final List<Map<String, dynamic>> labelValues = maxValue >= 100
        ? [
            {'val': '0%', 't': 0.0},
            {'val': '20%', 't': 0.20},
            {'val': '40%', 't': 0.40},
            {'val': '60%', 't': 0.60},
            {'val': '80%', 't': 0.80},
            {'val': '100%', 't': 1.0},
          ]
        : [
            {'val': '0', 't': 0.0},
            {'val': '20', 't': 0.25},
            {'val': '40', 't': 0.50},
            {'val': '60', 't': 0.75},
            {'val': '80', 't': 1.0},
          ];

    // Radius exactly at the midpoint of the gap between outerRimRadius and innerCircleRadius
    final rLabel = (outerRimRadius + innerCircleRadius) / 2;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    for (final item in labelValues) {
      final t = item['t'] as double;
      final text = item['val'] as String;
      final angle = startAngle + (t * sweepTotalAngle);

      final pos = Offset(
        center.dx + rLabel * math.cos(angle),
        center.dy + rLabel * math.sin(angle),
      );

      final isCurrentTier =
          (progressFraction >= (t - 0.125)) &&
          (progressFraction <= (t + 0.125));

      textPainter.text = TextSpan(
        text: text,
        style: GoogleFonts.orbitron(
          fontSize: size.width * 0.038,
          fontWeight: FontWeight.w800,
          color: isCurrentTier
              ? Colors.white
              : Colors.white.withValues(alpha: 0.95),
          shadows: [
            Shadow(
              color: Colors.black.withValues(alpha: 0.95),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
            Shadow(color: activeColor.withValues(alpha: 0.75), blurRadius: 6),
          ],
          letterSpacing: 0.2,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(pos.dx - textPainter.width / 2, pos.dy - textPainter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant RadialGaugePainter oldDelegate) {
    return oldDelegate.currentValue != currentValue ||
        oldDelegate.maxValue != maxValue ||
        oldDelegate.activeColor != activeColor;
  }
}
