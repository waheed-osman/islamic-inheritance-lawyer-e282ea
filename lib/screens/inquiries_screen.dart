import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../core/app_theme.dart';
import '../models/legal_inquiry_model.dart';
import '../providers/app_provider.dart';

class InquiriesScreen extends StatelessWidget {
  const InquiriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final inquiries = provider.inquiries;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الأسئلة والاستفسارات الخاصة'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        itemCount: inquiries.length,
        itemBuilder: (context, index) {
          final q = inquiries[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.secondary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          q.category,
                          style: const TextStyle(
                              color: AppTheme.secondary,
                              fontSize: 11,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${q.date.year}/${q.date.month}/${q.date.day}',
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 11),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    q.question,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    q.details,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const Divider(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('رد المستشار الشرعي والقانوني:',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: AppTheme.primary)),
                        const SizedBox(height: 4),
                        Text(q.answer,
                            style: const TextStyle(
                                fontSize: 13, height: 1.4)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.primary,
        child: const Icon(Icons.add_rounded, color: Colors.white),
        onPressed: () => _showAddInquiryDialog(context),
      ),
    );
  }

  void _showAddInquiryDialog(BuildContext context) {
    final questionController = TextEditingController();
    final detailsController = TextEditingController();
    final categoryController = TextEditingController(text: 'حالة خاصة');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('طرح استفسار أو سؤال جديد'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: questionController,
                decoration: const InputDecoration(labelText: 'السؤال الرئيسي'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: categoryController,
                decoration: const InputDecoration(labelText: 'التصنيف (مثلاً: تعصيب، عول)'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: detailsController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'تفاصيل الحالة'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              if (questionController.text.isNotEmpty) {
                final inquiry = LegalInquiry(
                  id: const Uuid().v4(),
                  question: questionController.text,
                  details: detailsController.text,
                  category: categoryController.text,
                  date: DateTime.now(),
                );
                context.read<AppProvider>().addInquiry(inquiry);
                Navigator.pop(ctx);
              }
            },
            child: const Text('إرسال'),
          ),
        ],
      ),
    );
  }
}
