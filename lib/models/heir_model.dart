class HeirInput {
  final String id;
  final String typeKey; // e.g. son, daughter, wife, father, mother, etc.
  final String arabicName;
  int count;
  bool isAlive;

  HeirInput({
    required this.id,
    required this.typeKey,
    required this.arabicName,
    this.count = 1,
    this.isAlive = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'typeKey': typeKey,
        'arabicName': arabicName,
        'count': count,
        'isAlive': isAlive,
      };

  factory HeirInput.fromJson(Map<String, dynamic> json) => HeirInput(
        id: json['id'],
        typeKey: json['typeKey'],
        arabicName: json['arabicName'],
        count: json['count'] ?? 1,
        isAlive: json['isAlive'] ?? true,
      );
}

class ShareResult {
  final String heirTitle;
  final String shareFraction;
  final double percentage;
  final int shareAmount; // if estate value provided

  ShareResult({
    required this.heirTitle,
    required this.shareFraction,
    required this.percentage,
    this.shareAmount = 0,
  });

  Map<String, dynamic> toJson() => {
        'heirTitle': heirTitle,
        'shareFraction': shareFraction,
        'percentage': percentage,
        'shareAmount': shareAmount,
      };

  factory ShareResult.fromJson(Map<String, dynamic> json) => ShareResult(
        heirTitle: json['heirTitle'],
        shareFraction: json['shareFraction'],
        percentage: json['percentage'],
        shareAmount: json['shareAmount'] ?? 0,
      );
}

class InheritanceCalculation {
  final String id;
  final String title;
  final DateTime date;
  final double estateValue;
  final List<ShareResult> results;
  final String notes;

  InheritanceCalculation({
    required this.id,
    required this.title,
    required this.date,
    required this.estateValue,
    required this.results,
    required this.notes,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'date': date.toIso8601String(),
        'estateValue': estateValue,
        'results': results.map((e) => e.toJson()).toList(),
        'notes': notes,
      };

  factory InheritanceCalculation.fromJson(Map<String, dynamic> json) =>
      InheritanceCalculation(
        id: json['id'],
        title: json['title'],
        date: DateTime.parse(json['date']),
        estateValue: (json['estateValue'] as num).toDouble(),
        results: (json['results'] as List)
            .map((e) => ShareResult.fromJson(e))
            .toList(),
        notes: json['notes'] ?? '',
      );
}
