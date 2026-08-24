import 'package:flutter/foundation.dart';
import '../models/organ_data_model.dart';
import '../models/biomarker_model.dart';
import '../models/activity_chart_model.dart';

class HealthDataProvider extends ChangeNotifier {
  bool _isPhenotypeMode = true;
  OrganType _selectedOrgan = OrganType.heart;
  bool _isOrganDrawerOpen = false;
  ActivityMetricType _selectedActivityMetric = ActivityMetricType.dopamine;
  BiomarkerDetailModel _selectedBiomarker = BiomarkerDetailModel.getSampleMentzer();
  final Map<OrganType, OrganDetailData> _organDataMap = OrganDataProvider.getOrganData();

  // Getters
  bool get isPhenotypeMode => _isPhenotypeMode;
  OrganType get selectedOrgan => _selectedOrgan;
  bool get isOrganDrawerOpen => _isOrganDrawerOpen;
  ActivityMetricType get selectedActivityMetric => _selectedActivityMetric;
  BiomarkerDetailModel get selectedBiomarker => _selectedBiomarker;
  Map<OrganType, OrganDetailData> get organDataMap => _organDataMap;
  OrganDetailData get currentOrganData => _organDataMap[_selectedOrgan]!;

  ActivityChartModel get currentActivityChart {
    if (_selectedActivityMetric == ActivityMetricType.dopamine) {
      return ActivityChartModel.getDopamineData();
    } else {
      return ActivityChartModel.getSerotoninData();
    }
  }

  // Setters & Actions
  void setPhenotypeMode(bool isPhenotype) {
    if (_isPhenotypeMode != isPhenotype) {
      _isPhenotypeMode = isPhenotype;
      notifyListeners();
    }
  }

  void selectOrgan(OrganType organ) {
    if (_selectedOrgan != organ) {
      _selectedOrgan = organ;
      notifyListeners();
    }
  }

  void toggleOrganDrawer() {
    _isOrganDrawerOpen = !_isOrganDrawerOpen;
    notifyListeners();
  }

  void closeOrganDrawer() {
    if (_isOrganDrawerOpen) {
      _isOrganDrawerOpen = false;
      notifyListeners();
    }
  }

  void selectActivityMetric(ActivityMetricType metric) {
    if (_selectedActivityMetric != metric) {
      _selectedActivityMetric = metric;
      notifyListeners();
    }
  }

  void selectBiomarker(BiomarkerDetailModel biomarker) {
    _selectedBiomarker = biomarker;
    notifyListeners();
  }

  void selectBiomarkerByName(String name, String value, String range) {
    // Generate biomarker detail based on clicked item
    _selectedBiomarker = BiomarkerDetailModel(
      name: name,
      value: double.tryParse(value) ?? 36.7,
      unit: 'mcg/dl',
      status: double.tryParse(value) != null && double.parse(value) > 40 ? 'optimal' : 'moderate',
      activeRangeBadge: 'Moderate $value',
      ranges: BiomarkerDetailModel.getSampleMentzer().ranges,
      parametersTitle: 'Parameters that are generally impacted by $name:',
      impactedParameters: BiomarkerDetailModel.getSampleMentzer().impactedParameters,
      aboutTitle: 'ABOUT $name'.toUpperCase(),
      aboutDescription: 'This biomarker is a critical cardiovascular and physiological indicator. Maintaining values within the reference interval ($range) supports metabolic balance and cellular longevity.',
    );
    notifyListeners();
  }
}
