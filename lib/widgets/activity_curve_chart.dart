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
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F1418),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.neonGreen.withValues(alpha: 0.7), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonGreen.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Metric Selector Buttons (Dopamine / Serotonin)
          Row(
            children: [
              _buildPillButton(
                title: 'Dopamine',
                isSelected: model.type == ActivityMetricType.dopamine,
                onTap: () => onMetricChanged?.call(ActivityMetricType.dopamine),
              ),
              const SizedBox(width: 12),
              _buildPillButton(
                title: 'Serotonin',
                isSelected: model.type == ActivityMetricType.serotonin,
                onTap: () => onMetricChanged?.call(ActivityMetricType.serotonin),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Chart Title
          Text(
            model.title,
            style: GoogleFonts.orbitron(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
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
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Main Chart Area
              Expanded(
                child: SizedBox(
                  height: 200,
                  child: CustomPaint(
                    size: const Size(double.infinity, 200),
                    painter: ActivitySplineChartPainter(model: model),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Phase Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: model.phases.map((phase) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.neonCyan,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    phase,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPillButton({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF16251E) : const Color(0xFF13181C),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.neonGreen : AppColors.borderSubtle,
            width: 1.4,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.neonGreen.withValues(alpha: 0.25),
                    blurRadius: 10,
                  )
                ]
              : null,
        ),
        child: Text(
          title,
          style: GoogleFonts.orbitron(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isSelected ? AppColors.neonGreen : AppColors.textSecondary,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

class ActivitySplineChartPainter extends CustomPainter {
  final ActivityChartModel model;

  ActivitySplineChartPainter({required this.model});

  @override
  void paint(Canvas canvas, Size size) {
    const leftMargin = 32.0;
    const bottomMargin = 24.0;
    final chartWidth = size.width - leftMargin;
    final chartHeight = size.height - bottomMargin;

    // 1. Draw Y-Axis Labels & Horizontal Grid Lines
    final yValues = [100, 90, 80, 70, 60, 50, 0];
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    final gridLinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = const Color(0xFF223038).withValues(alpha: 0.6);

    for (int i = 0; i < yValues.length; i++) {
      final yVal = yValues[i];
      // Normalize Y: 50 -> 100 maps to chartHeight -> 0 (0 is bottom anchor)
      double normY;
      if (yVal == 0) {
        normY = chartHeight;
      } else {
        final fraction = (yVal - 50) / 50.0;
        normY = chartHeight - (fraction * (chartHeight * 0.9));
      }

      // Draw label
      textPainter.text = TextSpan(
        text: '$yVal',
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: AppColors.textMuted,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(leftMargin - textPainter.width - 6, normY - textPainter.height / 2));

      // Draw dashed horizontal line
      if (yVal > 0) {
        _drawDashedLine(
          canvas,
          Offset(leftMargin, normY),
          Offset(size.width, normY),
          gridLinePaint,
        );
      }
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
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: AppColors.textMuted,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(px - textPainter.width / 2, chartHeight + 6));
    }

    // 3. Draw Baseline Dashed Line at y = baselineY (e.g. 76)
    final baselineFraction = (model.baselineY - 50) / 50.0;
    final baselineYPos = chartHeight - (baselineFraction * (chartHeight * 0.9));
    final baselinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = Colors.white.withValues(alpha: 0.7);
    _drawDashedLine(canvas, Offset(leftMargin, baselineYPos), Offset(size.width, baselineYPos), baselinePaint);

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

    // 6. Draw Gradient Area Fill Beneath Curve
    final fillPath = Path.from(path)
      ..lineTo(screenPoints.last.dx, chartHeight)
      ..lineTo(screenPoints.first.dx, chartHeight)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.neonGreen.withValues(alpha: 0.28),
          AppColors.warningOrange.withValues(alpha: 0.15),
          AppColors.alertRed.withValues(alpha: 0.05),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(leftMargin, 0, chartWidth, chartHeight));
    canvas.drawPath(fillPath, fillPaint);

    // 7. Draw Curve Glowing Stroke with Gradient Colors
    final strokeGradient = LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        AppColors.neonGreen,
        const Color(0xFF90E0EF),
        AppColors.warningYellow,
        AppColors.warningOrange,
        AppColors.alertRed,
        AppColors.alertRed,
        AppColors.neonGreen,
      ],
      stops: const [0.0, 0.2, 0.45, 0.65, 0.8, 0.9, 1.0],
    ).createShader(Rect.fromLTWH(leftMargin, 0, chartWidth, chartHeight));

    // Glow under stroke
    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5)
      ..shader = strokeGradient;
    canvas.drawPath(path, glowPaint);

    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.round
      ..shader = strokeGradient;
    canvas.drawPath(path, strokePaint);

    // 8. Draw Interactive Glowing Cyan Data Point Dots
    final dotFill = Paint()..color = AppColors.neonCyan;
    final dotGlow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4)
      ..color = AppColors.neonCyan.withValues(alpha: 0.8);
    final dotRing = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = Colors.white;

    for (int i = 0; i < screenPoints.length; i++) {
      final p = model.points[i];
      if (p.pointColor != null) {
        final pt = screenPoints[i];
        canvas.drawCircle(pt, 5.0, dotGlow);
        canvas.drawCircle(pt, 4.0, dotFill);
        canvas.drawCircle(pt, 4.0, dotRing);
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
