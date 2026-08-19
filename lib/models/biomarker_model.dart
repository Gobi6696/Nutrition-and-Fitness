import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class RangeTier {
  final String label;
  final String tierName;
  final Color color;

  const RangeTier({
    required this.label,
    required this.tierName,
    required this.color,
  });
}

class ImpactedParameter {
  final String title;
  final String description;

  const ImpactedParameter({required this.title, required this.description});
}

class BiomarkerDetailModel {
  final String name;
  final double value;
  final String unit;
  final String status;
  final String activeRangeBadge;
  final List<RangeTier> ranges;
  final String parametersTitle;
  final List<ImpactedParameter> impactedParameters;
  final String aboutTitle;
  final String aboutDescription;

  const BiomarkerDetailModel({
    required this.name,
    required this.value,
    required this.unit,
    required this.status,
    required this.activeRangeBadge,
    required this.ranges,
    required this.parametersTitle,
    required this.impactedParameters,
    required this.aboutTitle,
    required this.aboutDescription,
  });

  static BiomarkerDetailModel getSampleMentzer() {
    return const BiomarkerDetailModel(
      name: 'Mentzer',
      value: 36.7,
      unit: 'mcg/dl',
      status: 'optimal',
      activeRangeBadge: 'Moderate 36.7',
      ranges: [
        RangeTier(
          label: '< 4.46 mcg/dL',
          tierName: 'VERY LOW',
          color: AppColors.rangeVeryLow,
        ),
        RangeTier(
          label: '< 6.46 mcg/dL',
          tierName: 'OPTIMAL',
          color: AppColors.rangeOptimal,
        ),
        RangeTier(
          label: '< 8.46 mcg/dL',
          tierName: 'LOW',
          color: AppColors.rangeLow,
        ),
        RangeTier(
          label: '88.46 -9.2 mcg/dL',
          tierName: 'HIGH',
          color: AppColors.rangeHigh,
        ),
        RangeTier(
          label: '4.46 mcg/dL',
          tierName: 'MODERATE',
          color: AppColors.rangeModerate,
        ),
        RangeTier(
          label: '<10.46 -22.0  mg/dL',
          tierName: 'VERY HIGH',
          color: AppColors.rangeVeryHigh,
        ),
      ],
      parametersTitle:
          'Parameters that are generally impacted by LDL Cholesterol:',
      impactedParameters: [
        ImpactedParameter(
          title: 'Diet (saturated fat, sugar intake)',
          description:
              'Limit saturated fats and sugars to keep arteries clear and cholesterol in check.',
        ),
        ImpactedParameter(
          title: 'Physical activity levels',
          description:
              'Regular exercise strengthens the heart and improves circulation',
        ),
        ImpactedParameter(
          title: 'Body weight and waist circumference',
          description:
              'Maintaining a healthy weight reduces strain on the heart and lowers risk factors.',
        ),
      ],
      aboutTitle: 'ABOUT LDL CHOLESTEROL',
      aboutDescription:
          'LDL Cholesterol, often referred to as "bad cholesterol," plays a key role in heart health. Elevated LDL levels can lead to the buildup of plaque in arteries, increasing the risk of heart disease and stroke. Key functions and impacts of LDL cholesterol in the body include cellular repair, bile acid production, and steroid hormone synthesis.',
    );
  }
}
