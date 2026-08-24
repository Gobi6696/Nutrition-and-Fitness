import 'package:flutter/material.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_colors.dart';

enum OrganType { heart, lungs, kidneys, brain, bones, stomach, intestine }

enum RiskLevel { optimal, moderate, high, veryHigh, low }

class RiskMetricItem {
  final String name;
  final String referenceRange;
  final String value;
  final RiskLevel riskLevel;
  final Color statusColor;

  const RiskMetricItem({
    required this.name,
    required this.referenceRange,
    required this.value,
    required this.riskLevel,
    required this.statusColor,
  });
}

class OrganCallout {
  final String text;
  final Color borderColor;
  final Color dotColor;
  final bool hasViewDetails;
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final bool isDotFirst;
  final double dotSpacing;
  final double dotOffsetX;
  final double dotOffsetY;
  final Alignment targetAlignment;
  final Alignment badgeAlignment;

  const OrganCallout({
    required this.text,
    required this.borderColor,
    required this.dotColor,
    this.hasViewDetails = false,
    this.top,
    this.bottom,
    this.left,
    this.right,
    this.isDotFirst = false,
    this.dotSpacing = 8.0,
    this.dotOffsetX = 0.0,
    this.dotOffsetY = 0.0,
    this.targetAlignment = Alignment.center,
    this.badgeAlignment = Alignment.center,
  });
}

class OrganDetailData {
  final OrganType type;
  final String name;
  final String overviewTitle;
  final String image3D;
  final String iconPath;
  final double conditionScore;
  final String scoreTitle;
  // Used when conditionScore < 50 (e.g. 'Heart Attack (Myocardial Infarction)')
  final String scoreTitleLow;
  final String recommendationHeader;
  final String recommendationIntro;
  final List<String> recommendations;
  // If true, recommendations render as numbered bold list (Figma style for low score)
  final bool isNumberedList;
  final List<String> strengths;
  final List<String> weaknesses;
  final List<RiskMetricItem> riskAssessment;
  final List<OrganCallout> callouts;

  const OrganDetailData({
    required this.type,
    required this.name,
    required this.overviewTitle,
    required this.image3D,
    required this.iconPath,
    required this.conditionScore,
    required this.scoreTitle,
    this.scoreTitleLow = '',
    required this.recommendationHeader,
    required this.recommendationIntro,
    required this.recommendations,
    this.isNumberedList = false,
    required this.strengths,
    required this.weaknesses,
    required this.riskAssessment,
    required this.callouts,
  });

  /// Returns title based on score threshold
  String get displayScoreTitle =>
      (scoreTitleLow.isNotEmpty && conditionScore < 50)
      ? scoreTitleLow
      : scoreTitle;
}

class OrganDataProvider {
  static OrganDetailData getHeartConditionOptimalData() {
    return const OrganDetailData(
      type: OrganType.heart,
      name: 'Heart',
      overviewTitle: 'Heart Conditions Overview',
      image3D: AppAssets.heart3D,
      iconPath: AppAssets.heartIcon,
      conditionScore: 76,
      scoreTitle: 'Heart Condition',
      recommendationHeader: 'Heart Health Recommendation :',
      recommendationIntro:
          'Maintaining a healthy heart is essential for overall well-being and longevity.',
      isNumberedList: false,
      recommendations: [
        'Eating a heart-friendly diet rich in fruits, vegetables, whole grains, and lean proteins to support cardiovascular health.',
        'Reducing salt, sugar, and unhealthy fats to help manage blood pressure and cholesterol.',
        'Staying active with regular cardiovascular exercise, such as walking, cycling, or swimming, and consulting a doctor if any concerns arise early.',
        'Managing stress through relaxation techniques and maintaining regular check-ups to track heart function.',
      ],
      strengths: [
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
      ],
      weaknesses: [
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
        '0.05 HCV Antibody',
      ],
      riskAssessment: [
        RiskMetricItem(
          name: 'Mentzer',
          referenceRange: '12.3 - 15.5 secs',
          value: '16.7',
          riskLevel: RiskLevel.moderate,
          statusColor: AppColors.warningOrange,
        ),
        RiskMetricItem(
          name: 'HCV AntiBody',
          referenceRange: '< 0.389',
          value: '56.6',
          riskLevel: RiskLevel.optimal,
          statusColor: AppColors.neonGreen,
        ),
        RiskMetricItem(
          name: 'Apolipoprotine A1',
          referenceRange: '12.3 - 15.5 secs',
          value: '14.9',
          riskLevel: RiskLevel.high,
          statusColor: AppColors.alertRed,
        ),
        RiskMetricItem(
          name: 'Prothorombine Time',
          referenceRange: '12.3 - 15.5 secs',
          value: '6.2',
          riskLevel: RiskLevel.moderate,
          statusColor: AppColors.warningOrange,
        ),
        RiskMetricItem(
          name: 'HCV AntiBody',
          referenceRange: '< 0.389',
          value: '26.0',
          riskLevel: RiskLevel.optimal,
          statusColor: AppColors.neonGreen,
        ),
        RiskMetricItem(
          name: 'Immunoglobulin E2',
          referenceRange: '< 152.9 KUI/L',
          value: '69',
          riskLevel: RiskLevel.high,
          statusColor: AppColors.alertRed,
        ),
      ],
      callouts: [
        OrganCallout(
          text: 'Better Cardiac\nCondition than Past.',
          borderColor: AppColors.neonGreen,
          dotColor: AppColors.neonGreen,
          hasViewDetails: false,
          top: 24,
          left: 2,
          isDotFirst: false,
          dotSpacing: 2.0,
          dotOffsetX: -8.0,
          dotOffsetY: 25,
        ),
        OrganCallout(
          text: 'Recovery phase\nwith mild\ndiscomfort noted',
          borderColor: AppColors.neonGreen,
          dotColor: AppColors.neonGreen,
          hasViewDetails: true,
          top: 28,
          right: 0,
          isDotFirst: true,
          dotSpacing: 2.0,
          dotOffsetX: 4.0,
        ),
        OrganCallout(
          text: 'Notice a minor\nblockage in the lower\n4 th chamber.',
          borderColor: AppColors.alertRed,
          dotColor: AppColors.alertRed,
          hasViewDetails: false,
          top: 160,
          left: 0,
          isDotFirst: false,
          dotOffsetX: -14.0,
        ),
      ],
    );
  }

  static Map<OrganType, OrganDetailData> getOrganData() {
    return {
      OrganType.heart: const OrganDetailData(
        type: OrganType.heart,
        name: 'Heart',
        overviewTitle: 'Heart Conditions Overview',
        image3D: AppAssets.heart3D,
        iconPath: AppAssets.heartIcon,
        conditionScore: 30,
        scoreTitle: 'Heart Condition',
        scoreTitleLow: 'Heart Attack (Myocardial Infarction)',
        recommendationHeader:
            'For individuals who have experienced a heart attack (myocardial infarction), it is crucial to follow these health recommendations:',
        recommendationIntro: '',
        isNumberedList: true,
        recommendations: [
          'Adopt a Heart-Healthy Diet – Eat more fruits, vegetables, whole grains, and lean proteins. Reduce salt, sugar, and unhealthy fats.',
          'Regular Exercise – Engage in at least 30 minutes of moderate exercise (walking, cycling, swimming) most days of the week.',
          'Manage Stress – Practice meditation, deep breathing, or yoga to keep stress levels in check.',
          'Quit Smoking & Limit Alcohol – Avoid tobacco and limit alcohol intake to protect your heart.',
          'Monitor Blood Pressure & Cholesterol – Regularly check your vitals and follow medical advice if needed.',
          'Take Prescribed Medications – Follow your doctor\'s recommendations for heart health management.',
          'Seek Immediate Help for Symptoms – If you experience chest pain, shortness of breath, or nausea, get medical help immediately.',
        ],
        strengths: [],
        weaknesses: [
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
        ],
        riskAssessment: [
          RiskMetricItem(
            name: 'Mentzer',
            referenceRange: '12.3 - 15.5 secs',
            value: '16.7',
            riskLevel: RiskLevel.moderate,
            statusColor: AppColors.warningOrange,
          ),
          RiskMetricItem(
            name: 'HCV AntiBOdy',
            referenceRange: '< 0.389',
            value: '56.6',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
          RiskMetricItem(
            name: 'Apolipoprotine A1',
            referenceRange: '12.3 - 15.5 secs',
            value: '14.9',
            riskLevel: RiskLevel.high,
            statusColor: AppColors.alertRed,
          ),
          RiskMetricItem(
            name: 'Prothorombine Time',
            referenceRange: '12.3 - 15.5 secs',
            value: '6.2',
            riskLevel: RiskLevel.moderate,
            statusColor: AppColors.warningOrange,
          ),
          RiskMetricItem(
            name: 'HCV AntiBody',
            referenceRange: '< 0.389',
            value: '26.0',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
          RiskMetricItem(
            name: 'Immunoglobulin E2',
            referenceRange: '< 152.9 KUI/L',
            value: '69',
            riskLevel: RiskLevel.high,
            statusColor: AppColors.alertRed,
          ),
        ],
        callouts: [
          OrganCallout(
            text: 'Better Cardiac\nCondition than Past.',
            borderColor: AppColors.neonGreen,
            dotColor: AppColors.neonGreen,
            hasViewDetails: false,
            top: 24,
            left: 2,
            isDotFirst: false,
            dotSpacing: 2.0,
            dotOffsetX: -8.0,
            dotOffsetY: 25,
          ),
          OrganCallout(
            text: 'Recovery phase\nwith mild\ndiscomfort noted',
            borderColor: AppColors.neonGreen,
            dotColor: AppColors.neonGreen,
            hasViewDetails: true,
            top: 28,
            right: 0,
            isDotFirst: true,
            dotSpacing: 2.0,
            dotOffsetX: 4.0,
          ),
          OrganCallout(
            text: 'Notice a minor\nblockage in the lower\n4 th chamber.',
            borderColor: AppColors.alertRed,
            dotColor: AppColors.alertRed,
            hasViewDetails: false,
            top: 160,
            left: 0,
            isDotFirst: false,
            dotOffsetX: -14.0,
          ),
        ],
      ),
      OrganType.lungs: const OrganDetailData(
        type: OrganType.lungs,
        name: 'Lungs',
        overviewTitle: 'Lungs Conditions Overview',
        image3D: AppAssets.lungs3D,
        iconPath: AppAssets.lungsIcon,
        conditionScore: 66,
        scoreTitle: 'Lungs Condition',
        recommendationHeader: 'Lungs Health Recommendation :',
        recommendationIntro:
            'Maintaining healthy lungs is essential for overall well-being and vitality.',
        recommendations: [
          'Eating a lung-friendly diet rich in fruits, vegetables, whole grains, and antioxidants to support respiratory health.',
          'Avoiding smoking, air pollution, and harmful chemicals to protect lung function.',
          'Staying active with regular aerobic exercise, such as walking, swimming, or cycling, to strengthen lung capacity.',
          'Practicing deep breathing exercises and maintaining good posture.',
          'Ensuring clean indoor air quality and staying up to date with seasonal immunizations.',
        ],
        strengths: [
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
        ],
        weaknesses: [
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
        ],
        riskAssessment: [
          RiskMetricItem(
            name: 'Mentzer',
            referenceRange: '12.3 - 15.5 secs',
            value: '16.7',
            riskLevel: RiskLevel.moderate,
            statusColor: AppColors.warningOrange,
          ),
          RiskMetricItem(
            name: 'HCV AntiBody',
            referenceRange: '< 0.389',
            value: '56.6',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
          RiskMetricItem(
            name: 'Apolipoprotine A1',
            referenceRange: '12.3 - 15.5 secs',
            value: '14.9',
            riskLevel: RiskLevel.high,
            statusColor: AppColors.alertRed,
          ),
          RiskMetricItem(
            name: 'Prothorombine Time',
            referenceRange: '12.3 - 15.5 secs',
            value: '6.2',
            riskLevel: RiskLevel.moderate,
            statusColor: AppColors.warningOrange,
          ),
          RiskMetricItem(
            name: 'HCV AntiBody',
            referenceRange: '< 0.389',
            value: '26.0',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
          RiskMetricItem(
            name: 'Immunoglobulin E2',
            referenceRange: '< 152.9 KUI/L',
            value: '69',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
        ],
        callouts: [
          OrganCallout(
            text: 'Better Respiration\nCondition than Past.',
            borderColor: AppColors.neonGreen,
            dotColor: AppColors.neonGreen,
            hasViewDetails: false,
            top: 32,
            left: 0,
            isDotFirst: false,
          ),
          OrganCallout(
            text: 'Recovery phase\nwith better\noxygen Supply',
            borderColor: AppColors.neonGreen,
            dotColor: AppColors.neonGreen,
            hasViewDetails: true,
            top: 112,
            right: 0,
            isDotFirst: true,
          ),
          OrganCallout(
            text: 'Notice a minor\nblockage in the lower.',
            borderColor: AppColors.alertRed,
            dotColor: AppColors.alertRed,
            hasViewDetails: false,
            top: 168,
            left: 0,
            isDotFirst: false,
          ),
        ],
      ),
      OrganType.kidneys: const OrganDetailData(
        type: OrganType.kidneys,
        name: 'kidneys',
        overviewTitle: 'Kidneys Conditions Overview',
        image3D: AppAssets.kidneys3D,
        iconPath: AppAssets.kidneysIcon,
        conditionScore: 82,
        scoreTitle: 'Kidney Filtration & Electrolyte Balance',
        recommendationHeader: 'Kidneys Health Recommendation :',
        recommendationIntro:
            'Healthy kidneys ensure effective filtration of blood toxins and hydration regulation.',
        recommendations: [
          'Maintain optimal hydration by drinking 2.5–3 liters of water daily.',
          'Limit excess sodium and processed food intake to prevent renal blood vessel strain.',
          'Maintain balanced electrolyte levels including potassium and magnesium.',
        ],
        strengths: [
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
          '0.05 HCV Antibody',
        ],
        weaknesses: ['0.05 HCV Antibody', '0.05 HCV Antibody'],
        riskAssessment: [
          RiskMetricItem(
            name: 'Creatinine Clearance',
            referenceRange: '90 - 120 mL/min',
            value: '112.4',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
          RiskMetricItem(
            name: 'eGFR Filtration',
            referenceRange: '> 90 mL/min',
            value: '98.2',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
        ],
        callouts: [
          OrganCallout(
            text: 'Optimal Filtration\nRate maintained',
            borderColor: AppColors.neonGreen,
            dotColor: AppColors.neonGreen,
            hasViewDetails: false,
            top: 50,
            left: 4,
            isDotFirst: false,
          ),
        ],
      ),
      OrganType.brain: const OrganDetailData(
        type: OrganType.brain,
        name: 'Brain',
        overviewTitle: 'Neurological Conditions Overview',
        image3D: AppAssets.brain3D,
        iconPath: AppAssets.brainIcon,
        conditionScore: 88,
        scoreTitle: 'Neurotransmitter & Cognitive Score',
        recommendationHeader: 'Cognitive & Neuro Balance Recommendations:',
        recommendationIntro:
            'Consistent sleep cycles and mental stimulation maintain neuroplasticity.',
        recommendations: [
          'Ensure 7.5 to 8 hours of uninterrupted restorative REM sleep.',
          'Supplement with Omega-3 DHA for membrane fluidity and cognitive support.',
        ],
        strengths: ['0.05 HCV Antibody', '0.05 HCV Antibody'],
        weaknesses: ['0.05 HCV Antibody'],
        riskAssessment: [
          RiskMetricItem(
            name: 'Dopamine Turnover',
            referenceRange: '50 - 100 ng/mL',
            value: '84.2',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
        ],
        callouts: [
          OrganCallout(
            text: 'High Cognitive Focus\nand neurotransmitter flux',
            borderColor: AppColors.neonGreen,
            dotColor: AppColors.neonGreen,
            hasViewDetails: true,
            top: 40,
            left: 4,
            isDotFirst: false,
          ),
        ],
      ),
      OrganType.bones: const OrganDetailData(
        type: OrganType.bones,
        name: 'Bones',
        overviewTitle: 'Skeletal & Spine Overview',
        image3D: AppAssets.bones3D,
        iconPath: AppAssets.bonesIcon,
        conditionScore: 74,
        scoreTitle: 'Bone Mineral Density & Spine Alignment',
        recommendationHeader: 'Skeletal Health Recommendations:',
        recommendationIntro:
            'Weight bearing exercises enhance bone remodeling and structural strength.',
        recommendations: [
          'Ensure sufficient Vitamin D3 & K2 intake with morning sunlight.',
          'Incorporate resistance training to stimulate osteoblast activity.',
        ],
        strengths: ['0.05 HCV Antibody', '0.05 HCV Antibody'],
        weaknesses: ['0.05 HCV Antibody'],
        riskAssessment: [
          RiskMetricItem(
            name: 'Calcium Ionized',
            referenceRange: '4.6 - 5.3 mg/dL',
            value: '4.9',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
        ],
        callouts: [
          OrganCallout(
            text: 'Recovery slight\npain in the left\nside neck.',
            borderColor: AppColors.neonGreen,
            dotColor: AppColors.neonGreen,
            hasViewDetails: true,
            top: 60,
            left: 4,
            isDotFirst: false,
          ),
        ],
      ),
      OrganType.stomach: const OrganDetailData(
        type: OrganType.stomach,
        name: 'Stomach',
        overviewTitle: 'Gastric Health Overview',
        image3D: AppAssets.stomach3D,
        iconPath: AppAssets.stomachIcon,
        conditionScore: 79,
        scoreTitle: 'Gastric Acid & Digestive Function',
        recommendationHeader: 'Digestive System Recommendations:',
        recommendationIntro:
            'Balanced mucosal lining protects against gastric reflux and optimizes nutrient breakdown.',
        recommendations: [
          'Avoid late-night meals within 3 hours of sleeping.',
          'Incorporate fermented foods to promote gut microflora diversity.',
        ],
        strengths: ['0.05 HCV Antibody', '0.05 HCV Antibody'],
        weaknesses: ['0.05 HCV Antibody'],
        riskAssessment: [
          RiskMetricItem(
            name: 'Pepsinogen Ratio',
            referenceRange: '> 3.0',
            value: '4.2',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
        ],
        callouts: [
          OrganCallout(
            text: 'Optimal Gastric\nAcid Balance',
            borderColor: AppColors.neonGreen,
            dotColor: AppColors.neonGreen,
            hasViewDetails: false,
            top: 50,
            left: 4,
            isDotFirst: false,
          ),
        ],
      ),
      OrganType.intestine: const OrganDetailData(
        type: OrganType.intestine,
        name: 'Intestine',
        overviewTitle: 'Gut Microbiome & Intestinal Overview',
        image3D: AppAssets.intestine3D,
        iconPath: AppAssets.intestineIcon,
        conditionScore: 84,
        scoreTitle: 'Microbiome Diversity & Barrier Integrity',
        recommendationHeader: 'Intestinal Barrier Recommendations:',
        recommendationIntro:
            'A diverse microbiome enhances immunity and neurotransmitter production.',
        recommendations: [
          'Consume 30+ distinct plant species per week for prebiotic fiber diversity.',
          'Avoid chronic NSAID use to maintain tight junction mucosal barrier.',
        ],
        strengths: ['0.05 HCV Antibody', '0.05 HCV Antibody'],
        weaknesses: ['0.05 HCV Antibody'],
        riskAssessment: [
          RiskMetricItem(
            name: 'Zonulin Marker',
            referenceRange: '< 30 ng/mL',
            value: '22.4',
            riskLevel: RiskLevel.optimal,
            statusColor: AppColors.neonGreen,
          ),
        ],
        callouts: [
          OrganCallout(
            text: 'High Microbiome\nDiversity Index',
            borderColor: AppColors.neonGreen,
            dotColor: AppColors.neonGreen,
            hasViewDetails: false,
            top: 50,
            left: 4,
            isDotFirst: false,
          ),
        ],
      ),
    };
  }
}
