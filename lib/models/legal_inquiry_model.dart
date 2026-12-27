class LegalInquiry {
  final String id;
  final String question;
  final String details;
  final String category;
  final DateTime date;
  String answer;

  LegalInquiry({
    required this.id,
    required this.question,
    required this.details,
    required this.category,
    required this.date,
    this.answer = 'قيد الدراسة من المستشار الشرعي والقانوني...',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'question': question,
        'details': details,
        'category': category,
        'date': date.toIso8601String(),
        'answer': answer,
      };

  factory LegalInquiry.fromJson(Map<String, dynamic> json) => LegalInquiry(
        id: json['id'],
        question: json['question'],
        details: json['details'],
        category: json['category'],
        date: DateTime.parse(json['date']),
        answer: json['answer'] ?? '',
      );
}
