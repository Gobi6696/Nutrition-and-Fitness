import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../models/activity_chart_model.dart';

class ActivityCurveChart extends StatelessWidget {
  final ActivityChartModel model;
  final Function(ActivityMetricType)? onMetricChanged;

  const ActivityCurveChart({
    super.key,
    required this.model,
    this.onMetricChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. Standalone Segmented Pill Switch (Dopamine / Serotonin)
        Center(child: _buildSegmentedPillSwitch()),

        const SizedBox(height: 18),

        // 2. Main Chart Card Container
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF090E13),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF1B4D3E), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Chart Title
              Center(
                child: Text(
                  model.title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.orbitron(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Chart Canvas with Y-Axis Title & Grid
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Vertical Y-Axis Label
                  RotatedBox(
                    quarterTurns: 3,
                    child: Text(
                      model.yAxisTitle,
                      style: GoogleFonts.orbitron(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  // Main Chart Area with Transparent Overlay Legend Badge
                  Expanded(
                    child: SizedBox(
                      height: 195,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned.fill(
                            child: CustomPaint(
                              size: const Size(double.infinity, 195),
                              painter: ActivitySplineChartPainter(model: model),
                            ),
                          ),
                          // Top Right Transparent Legend Badge with Orb
                          Positioned(
                            top: 2,
                            right: 4,
                            child: _buildLegendBadge(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSegmentedPillSwitch() {
    final isDopamine = model.type == ActivityMetricType.dopamine;

    return Container(
      width: 280,
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF090E13),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF1B4D3E), width: 1.2),
      ),
      child: Row(
        children: [
          // Dopamine Segment
          Expanded(
            child: GestureDetector(
              onTap: () => onMetricChanged?.call(ActivityMetricType.dopamine),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: isDopamine
                      ? const LinearGradient(
                          colors: [Color(0xFF00C853), Color(0xFF00E676)],
                        )
                      : null,
                  boxShadow: isDopamine
                      ? [
                          BoxShadow(
                            color: const Color(
                              0xFF00E676,
                            ).withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  'Dopamine',
                  style: GoogleFonts.orbitron(
                    fontSize: 12,
                    fontWeight: isDopamine ? FontWeight.w700 : FontWeight.w600,
                    color: isDopamine ? Colors.white : const Color(0xFF8B9BA8),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
          // Serotonin Segment
          Expanded(
            child: GestureDetector(
              onTap: () => onMetricChanged?.call(ActivityMetricType.serotonin),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: !isDopamine
                      ? const LinearGradient(
                          colors: [Color(0xFF00C853), Color(0xFF00E676)],
                        )
                      : null,
                  boxShadow: !isDopamine
                      ? [
                          BoxShadow(
                            color: const Color(
                              0xFF00E676,
                            ).withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  'Serotonin',
                  style: GoogleFonts.orbitron(
                    fontSize: 12,
                    fontWeight: !isDopamine ? FontWeight.w700 : FontWeight.w600,
                    color: !isDopamine ? Colors.white : const Color(0xFF8B9BA8),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendBadge() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 3D Iridescent Orb Icon
        Container(
          width: 22,
          height: 22,
          margin: const EdgeInsets.only(top: 2, right: 6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              center: Alignment(-0.35, -0.35),
              radius: 0.9,
              colors: [
                Color(0xFFE8EAFF),
                Color(0xFF809BFF),
                Color(0xFF5B36FE),
                Color(0xFF14123E),
              ],
              stops: [0.0, 0.35, 0.7, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7052FF).withValues(alpha: 0.5),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
        ),

        // Transparent Legend Box
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFF070E14).withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: const Color(0xFF1E2F3C).withValues(alpha: 0.35),
              width: 0.8,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLegendItem('Warm Up Phase', const [
                Color(0xFF69F0AE),
                Color(0xFF00E676),
              ]),
              const SizedBox(height: 3.5),
              _buildLegendItem('Peak Activity', const [
                Color(0xFFFF5252),
                Color(0xFFFF1744),
              ]),
              const SizedBox(height: 3.5),
              _buildLegendItem('Recovery Phase', const [
                Color(0xFFFFD740),
                Color(0xFFFF9100),
              ]),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(String label, List<Color> dotGradient) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: const Alignment(-0.2, -0.2),
              colors: dotGradient,
            ),
            boxShadow: [
              BoxShadow(
                color: dotGradient.first.withValues(alpha: 0.6),
                blurRadius: 4,
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 9,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}

class ActivitySplineChartPainter extends CustomPainter {
  final ActivityChartModel model;

  ActivitySplineChartPainter({required this.model});

  @override
  void paint(Canvas canvas, Size size) {
    const leftMargin = 26.0;
    const bottomMargin = 22.0;
    final chartWidth = size.width - leftMargin;
    final chartHeight = size.height - bottomMargin;

    // 1. Draw Y-Axis Labels & Horizontal Grid Lines
    final yValues = [100, 90, 80, 70, 60, 50];
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    final gridLinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.6
      ..color = const Color(0xFF1E2C35).withValues(alpha: 0.45);

    for (int i = 0; i < yValues.length; i++) {
      final yVal = yValues[i];
      final fraction = (yVal - 50) / 50.0;
      final normY = chartHeight - (fraction * (chartHeight * 0.9));

      // Draw Y label
      textPainter.text = TextSpan(
        text: '$yVal',
        style: GoogleFonts.inter(
          fontSize: 9,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF6B7C8D),
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          leftMargin - textPainter.width - 5,
          normY - textPainter.height / 2,
        ),
      );

      // Draw dashed horizontal line
      _drawDashedLine(
        canvas,
        Offset(leftMargin, normY),
        Offset(size.width, normY),
        gridLinePaint,
      );
    }

    // 2. Draw X-Axis Labels & Vertical Grid Lines
    final xValues = [0, 20, 40, 60, 80, 100, 120];
    for (final xVal in xValues) {
      final xFraction = xVal / 120.0;
      final px = leftMargin + (xFraction * chartWidth);

      // Draw dashed vertical line
      _drawDashedLine(
        canvas,
        Offset(px, 0),
        Offset(px, chartHeight),
        gridLinePaint,
      );

      // Draw X Label
      textPainter.text = TextSpan(
        text: '$xVal',
        style: GoogleFonts.inter(
          fontSize: 9,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF6B7C8D),
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(px - textPainter.width / 2, chartHeight + 5),
      );
    }

    // 3. Draw Baseline Dashed Line at y = baselineY (76)
    final baselineFraction = (model.baselineY - 50) / 50.0;
    final baselineYPos = chartHeight - (baselineFraction * (chartHeight * 0.9));
    final baselinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = Colors.white.withValues(alpha: 0.65);
    _drawDashedLine(
      canvas,
      Offset(leftMargin, baselineYPos),
      Offset(size.width, baselineYPos),
      baselinePaint,
    );

    // 4. Calculate Screen Points from Data Points
    final screenPoints = <Offset>[];
    for (final p in model.points) {
      final xFrac = (p.x / 120.0).clamp(0.0, 1.0);
      final yFrac = ((p.y - 50) / 50.0).clamp(0.0, 1.0);

      final px = leftMargin + (xFrac * chartWidth);
      final py = chartHeight - (yFrac * (chartHeight * 0.9));
      screenPoints.add(Offset(px, py));
    }

    if (screenPoints.isEmpty) return;

    // 5. Build Smooth Cubic Bezier Spline Path
    final path = Path();
    path.moveTo(screenPoints.first.dx, screenPoints.first.dy);

    for (int i = 0; i < screenPoints.length - 1; i++) {
      final p0 = i > 0 ? screenPoints[i - 1] : screenPoints[i];
      final p1 = screenPoints[i];
      final p2 = screenPoints[i + 1];
      final p3 = i < screenPoints.length - 2 ? screenPoints[i + 2] : p2;

      // Catmull-Rom to Cubic Bezier conversion
      final cp1x = p1.dx + (p2.dx - p0.dx) / 6;
      final cp1y = p1.dy + (p2.dy - p0.dy) / 6;
      final cp2x = p2.dx - (p3.dx - p1.dx) / 6;
      final cp2y = p2.dy - (p3.dy - p1.dy) / 6;

      path.cubicTo(cp1x, cp1y, cp2x, cp2y, p2.dx, p2.dy);
    }

    // 6. Draw Subtle Gradient Area Fill Beneath Curve
    final fillPath = Path.from(path)
      ..lineTo(screenPoints.last.dx, chartHeight)
      ..lineTo(screenPoints.first.dx, chartHeight)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF00E599).withValues(alpha: 0.18),
          const Color(0xFFFF9100).withValues(alpha: 0.08),
          const Color(0xFFFF4848).withValues(alpha: 0.02),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(leftMargin, 0, chartWidth, chartHeight));
    canvas.drawPath(fillPath, fillPaint);

    // 7. Draw Thin Elegant Glowing Stroke
    final strokeGradient = const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        Color(0xFF39FF14), // Bright neon green (Warm Up)
        Color(0xFF00E599),
        Color(0xFFD4E157), // Golden lime
        Color(0xFFFFD600), // Yellow
        Color(0xFFFF9100), // Orange
        Color(0xFFFF4848), // Peak red
        Color(0xFFFF2222), // Deep red
      ],
      stops: [0.0, 0.22, 0.45, 0.65, 0.80, 0.92, 1.0],
    ).createShader(Rect.fromLTWH(leftMargin, 0, chartWidth, chartHeight));

    // Under-glow
    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0)
      ..shader = strokeGradient;
    canvas.drawPath(path, glowPaint);

    // Thin sharp main line
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..shader = strokeGradient;
    canvas.drawPath(path, strokePaint);

    // 8. Draw Cyan Data Point Dots
    final dotFill = Paint()..color = const Color(0xFF00D2FF);
    final dotGlow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.5)
      ..color = const Color(0xFF00D2FF).withValues(alpha: 0.85);
    final dotRing = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = Colors.white;

    for (int i = 0; i < screenPoints.length; i++) {
      final p = model.points[i];
      if (p.pointColor != null) {
        final pt = screenPoints[i];
        canvas.drawCircle(pt, 4.5, dotGlow);
        canvas.drawCircle(pt, 2.8, dotFill);
        canvas.drawCircle(pt, 2.8, dotRing);
      }
    }
  }

  void _drawDashedLine(Canvas canvas, Offset p1, Offset p2, Paint paint) {
    const dashWidth = 3.5;
    const dashSpace = 3.5;
    final dx = p2.dx - p1.dx;
    final dy = p2.dy - p1.dy;
    final distance = (p2 - p1).distance;
    final count = (distance / (dashWidth + dashSpace)).floor();

    for (int i = 0; i < count; i++) {
      final startFraction = (i * (dashWidth + dashSpace)) / distance;
      final endFraction = (i * (dashWidth + dashSpace) + dashWidth) / distance;
      canvas.drawLine(
        Offset(p1.dx + dx * startFraction, p1.dy + dy * startFraction),
        Offset(p1.dx + dx * endFraction, p1.dy + dy * endFraction),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant ActivitySplineChartPainter oldDelegate) {
    return oldDelegate.model != model;
  }
}
