import 'package:flutter_test/flutter_test.dart';
import 'package:healthdatahub/main.dart';
import 'package:healthdatahub/models/organ_data_model.dart';
import 'package:healthdatahub/providers/health_data_provider.dart';

void main() {
  testWidgets('Health Data Hub app smoke test and screen rendering', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const HealthDataHubApp());
    await tester.pump();

    // Verify main screen elements
    expect(find.text('Phenotype'), findsAtLeast(1));
    expect(find.text('Genotype'), findsOneWidget);
    expect(find.text('Health Conditions Overview'), findsOneWidget);
    expect(find.text('Dopamine'), findsOneWidget);
    expect(find.text('Serotonin'), findsOneWidget);
    expect(find.text('Immune system strength'), findsOneWidget);
  });

  test('HealthDataProvider state transitions', () {
    final provider = HealthDataProvider();

    expect(provider.isPhenotypeMode, true);
    expect(provider.selectedOrgan, OrganType.heart);

    provider.setPhenotypeMode(false);
    expect(provider.isPhenotypeMode, false);

    provider.selectOrgan(OrganType.lungs);
    expect(provider.selectedOrgan, OrganType.lungs);
    expect(provider.currentOrganData.name, 'Lungs');
  });
}
