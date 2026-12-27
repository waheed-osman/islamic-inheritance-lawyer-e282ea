import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islamic_inheritance_lawyer/models/heir_model.dart';
import 'package:islamic_inheritance_lawyer/services/inheritance_calculator_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues(<String, Object>{});
  TestWidgetsFlutterBinding.ensureInitialized();

  group('InheritanceCalculatorService Tests', () {
    test('Calculate basic shares correctly', () {
      final heirs = [
        HeirInput(id: '1', typeKey: 'son', arabicName: 'ابن', count: 1, isAlive: true),
        HeirInput(id: '2', typeKey: 'daughter', arabicName: 'بنت', count: 1, isAlive: true),
      ];

      final results = InheritanceCalculatorService.calculate(
        heirs: heirs,
        estateValue: 120000,
      );

      expect(results.length, 2);
      expect(results[0].shareAmount, greaterThan(0));
    });

    test('Empty heirs returns default empty result', () {
      final results = InheritanceCalculatorService.calculate(
        heirs: [],
        estateValue: 100000,
      );

      expect(results.length, 1);
      expect(results[0].percentage, 0.0);
    });
  });
}
