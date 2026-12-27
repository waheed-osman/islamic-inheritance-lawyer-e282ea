class LegalDeadline {
  final String id;
  final String title;
  final String caseNumber;
  final DateTime deadlineDate;
  final String notes;
  bool isCompleted;

  LegalDeadline({
    required this.id,
    required this.title,
    required this.caseNumber,
    required this.deadlineDate,
    required this.notes,
    this.isCompleted = false,
  });

  String get status {
    if (isCompleted) return 'منجز';
    final now = DateTime.now();
    final difference = deadlineDate.difference(DateTime(now.year, now.month, now.day)).inDays;
    if (difference < 0) return 'منتهي';
    if (difference <= 3) return 'حرج وقريب';
    return 'ساري';
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'caseNumber': caseNumber,
        'deadlineDate': deadlineDate.toIso8601String(),
        'notes': notes,
        'isCompleted': isCompleted,
      };

  factory LegalDeadline.fromJson(Map<String, dynamic> json) => LegalDeadline(
        id: json['id'],
        title: json['title'],
        caseNumber: json['caseNumber'],
        deadlineDate: DateTime.parse(json['deadlineDate']),
        notes: json['notes'] ?? '',
        isCompleted: json['isCompleted'] ?? false,
      );
}
