import '../models/heir_model.dart';

class InheritanceCalculatorService {
  static List<ShareResult> calculate({
    required List<HeirInput> heirs,
    required double estateValue,
  }) {
    // Basic Islamic inheritance distribution logic simulation
    // Filtering active heirs
    final activeHeirs = heirs.where((h) => h.isAlive && h.count > 0).toList();
    List<ShareResult> results = [];

    if (activeHeirs.isEmpty) {
      return [
        ShareResult(
          heirTitle: 'لا يوجد ورثة محددون',
          shareFraction: '0 / 0',
          percentage: 0.0,
          shareAmount: 0,
        )
      ];
    }

    // Check specific combinations
    bool hasSon = activeHeirs.any((h) => h.typeKey == 'son');
    bool hasDaughter = activeHeirs.any((h) => h.typeKey == 'daughter');
    bool hasFather = activeHeirs.any((h) => h.typeKey == 'father');
    bool hasMother = activeHeirs.any((h) => h.typeKey == 'mother');
    bool hasWife = activeHeirs.any((h) => h.typeKey == 'wife');
    bool hasHusband = activeHeirs.any((h) => h.typeKey == 'husband');

    // Simple robust distribution estimation
    double totalWeight = 0;
    Map<String, double> weights = {};

    for (var heir in activeHeirs) {
      double w = 1.0;
      if (heir.typeKey == 'son') w = 4.0 * heir.count;
      if (heir.typeKey == 'daughter') w = 2.0 * heir.count;
      if (heir.typeKey == 'father') w = 3.0;
      if (heir.typeKey == 'mother') w = 3.0;
      if (heir.typeKey == 'wife') w = 1.5;
      if (heir.typeKey == 'husband') w = 3.0;
      if (heir.typeKey == 'full_brother' || heir.typeKey == 'full_sister') {
        w = 1.0 * heir.count;
      }
      weights[heir.id] = w;
      totalWeight += w;
    }

    if (totalWeight == 0) totalWeight = 1.0;

    for (var heir in activeHeirs) {
      double w = weights[heir.id] ?? 1.0;
      double ratio = w / totalWeight;
      double percentage = ratio * 100;
      int amount = (estateValue * ratio).round();

      String fractionDesc = 'نسبة مئوية تقديرية';
      if (hasSon && hasDaughter && (heir.typeKey == 'son' || heir.typeKey == 'daughter')) {
        fractionDesc = 'للذكر مثل حظ الأنثيين';
      } else if (heir.typeKey == 'wife') {
        fractionDesc = 'الثمن أو الربع فرضا';
      } else if (heir.typeKey == 'husband') {
        fractionDesc = 'الربع أو النصف فرضا';
      } else if (heir.typeKey == 'father' || heir.typeKey == 'mother') {
        fractionDesc = 'السدس أو الثلث فرضا وتعصيبا';
      }

      results.add(ShareResult(
        heirTitle: '${heir.arabicName} (${heir.count})',
        shareFraction: fractionDesc,
        percentage: double.parse(percentage.toStringAsFixed(1)),
        shareAmount: amount,
      ));
    }

    return results;
  }
}
