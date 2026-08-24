import 'package:flutter_test/flutter_test.dart';
import 'package:healthdatahub/main.dart';
import 'package:healthdatahub/models/organ_data_model.dart';
import 'package:healthdatahub/providers/health_data_provider.dart';

void main() {
  testWidgets('Health Data Hub splash screen, landing page, and navigation test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const HealthDataHubApp());
    await tester.pump();

    // Verify Splash Screen elements initially
    expect(find.text('HEALTH DATA HUB'), findsOneWidget);
    expect(find.text('INTELLIGENT HEALTH & NUTRITION'), findsOneWidget);

    // Fast-forward 3 seconds for splash screen timer and transition
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));

    // Verify Personalized Nutrition Landing Screen
    expect(find.text('Personalized Nutrition'), findsOneWidget);

    // Tap "Personalized Nutrition" button to navigate to main dashboard
    await tester.tap(find.text('Personalized Nutrition'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));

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
