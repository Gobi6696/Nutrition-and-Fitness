import 'dart:ui';
import '../core/theme/app_colors.dart';

enum ActivityMetricType {
  dopamine,
  serotonin,
}

class ChartDataPoint {
  final double x; // Time in minutes
  final double y; // Value 0 - 100
  final String? label;
  final Color? pointColor;

  const ChartDataPoint({
    required this.x,
    required this.y,
    this.label,
    this.pointColor,
  });
}

class ActivityChartModel {
  final ActivityMetricType type;
  final String title;
  final String yAxisTitle;
  final List<ChartDataPoint> points;
  final List<String> phases;
  final double baselineY;

  const ActivityChartModel({
    required this.type,
    required this.title,
    required this.yAxisTitle,
    required this.points,
    required this.phases,
    this.baselineY = 76.0,
  });

  static ActivityChartModel getDopamineData() {
    return const ActivityChartModel(
      type: ActivityMetricType.dopamine,
      title: 'Dopamine Levels During Physical Activity',
      yAxisTitle: 'Meditation Stats',
      baselineY: 76.0,
      phases: ['Warm Up Phase', 'Peak Activity', 'Recovery Phase'],
      points: [
        ChartDataPoint(x: 0, y: 76, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 14, y: 96, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 24, y: 80, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 37, y: 56, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 60, y: 76, pointColor: null),
        ChartDataPoint(x: 79, y: 55, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 104, y: 50, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 120, y: 67, pointColor: AppColors.neonCyan),
      ],
    );
  }

  static ActivityChartModel getSerotoninData() {
    return const ActivityChartModel(
      type: ActivityMetricType.serotonin,
      title: 'Serotonin Flux & Post-Exercise Balance',
      yAxisTitle: 'Neuro Balance',
      baselineY: 70.0,
      phases: ['Warm Up Phase', 'Peak Activity', 'Recovery Phase'],
      points: [
        ChartDataPoint(x: 0, y: 65, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 18, y: 78, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 35, y: 90, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 55, y: 82, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 75, y: 88, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 95, y: 72, pointColor: AppColors.neonCyan),
        ChartDataPoint(x: 120, y: 85, pointColor: AppColors.neonCyan),
      ],
    );
  }
}
