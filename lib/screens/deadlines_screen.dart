import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../core/app_theme.dart';
import '../models/legal_deadline_model.dart';
import '../providers/app_provider.dart';

class DeadlinesScreen extends StatelessWidget {
  const DeadlinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final deadlines = provider.deadlines;

    return Scaffold(
      appBar: AppBar(
        title: const Text('المواعيد والمهل القانونية'),
      ),
      body: deadlines.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.alarm_off_rounded,
                      size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  const Text('لا توجد مواعيد مسجلة',
                      style: TextStyle(fontSize: 16, color: Colors.grey)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppTheme.pagePadding),
              itemCount: deadlines.length,
              itemBuilder: (context, index) {
                final d = deadlines[index];
                Color badgeColor = AppTheme.accent;
                if (d.status == 'منتهي') badgeColor = Colors.red;
                if (d.status == 'حرج وقريب') badgeColor = Colors.orange;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                d.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: badgeColor.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: badgeColor),
                              ),
                              child: Text(
                                d.status,
                                style: TextStyle(
                                  color: badgeColor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text('رقم القضية: ${d.caseNumber}',
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 13)),
                        const SizedBox(height: 4),
                        Text(
                          'الموعد النهائي: ${d.deadlineDate.year}/${d.deadlineDate.month}/${d.deadlineDate.day}',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 13),
                        ),
                        if (d.notes.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(d.notes,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12)),
                        ],
                        const Divider(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton.icon(
                              onPressed: () {
                                d.isCompleted = !d.isCompleted;
                                provider.updateDeadline(d);
                              },
                              icon: Icon(
                                d.isCompleted
                                    ? Icons.check_box_rounded
                                    : Icons.check_box_outline_blank_rounded,
                                size: 18,
                              ),
                              label: Text(d.isCompleted
                                  .toString()
                                  .replaceAll('true', 'منجز')
                                  .replaceAll('false', 'تعليم كمكتمل')),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline_rounded,
                                  color: Colors.red),
                              onPressed: () => provider.deleteDeadline(d.id),
                            ),
                          ],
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
        onPressed: () => _showAddDeadlineDialog(context),
      ),
    );
  }

  void _showAddDeadlineDialog(BuildContext context) {
    final titleController = TextEditingController();
    final caseController = TextEditingController();
    final notesController = TextEditingController();
    DateTime selectedDate = DateTime.now().add(Duration(days: 7));

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إضافة موعد أو مهلة قانونية'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'عنوان الموعد أو الطعن'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: caseController,
                decoration: const InputDecoration(labelText: 'رقم القضية / التركة'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(labelText: 'ملاحظات تفصيلية'),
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
              if (titleController.text.isNotEmpty) {
                final deadline = LegalDeadline(
                  id: const Uuid().v4(),
                  title: titleController.text,
                  caseNumber: caseController.text,
                  deadlineDate: selectedDate,
                  notes: notesController.text,
                );
                context.read<AppProvider>().addDeadline(deadline);
                Navigator.pop(ctx);
              }
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
}
