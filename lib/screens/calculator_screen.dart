import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../core/app_theme.dart';
import '../models/heir_model.dart';
import '../providers/app_provider.dart';
import '../services/inheritance_calculator_service.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _estateController = TextEditingController(text: '100000');
  final TextEditingController _titleController = TextEditingController(text: 'تركة المرحوم /ـة');

  final List<HeirInput> _heirs = [
    HeirInput(id: '1', typeKey: 'son', arabicName: 'ابن', count: 1, isAlive: true),
    HeirInput(id: '2', typeKey: 'daughter', arabicName: 'بنت', count: 1, isAlive: true),
    HeirInput(id: '3', typeKey: 'wife', arabicName: 'زوجة', count: 1, isAlive: true),
    HeirInput(id: '4', typeKey: 'father', arabicName: 'أب', count: 1, isAlive: false),
    HeirInput(id: '5', typeKey: 'mother', arabicName: 'أم', count: 1, isAlive: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('حاسبة المواريث الشرعية'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('بيانات التركة',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'عنوان التركة / اسم المتوفى',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _estateController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'قيمة التركة الإجمالية',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.monetization_on_rounded),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'تحديد الورثة الأحياء وأعدادهم',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _heirs.length,
              itemBuilder: (context, index) {
                final heir = _heirs[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      children: [
                        Checkbox(
                          value: heir.isAlive,
                          activeColor: AppTheme.primary,
                          onChanged: (val) {
                            setState(() {
                              heir.isAlive = val ?? false;
                            });
                          },
                        ),
                        Expanded(
                          child: Text(
                            heir.arabicName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: heir.isAlive
                                  ? Theme.of(context).colorScheme.onSurface
                                  : Colors.grey,
                            ),
                          ),
                        ),
                        if (heir.isAlive)
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: heir.count > 1
                                    ? () {
                                        setState(() {
                                          heir.count--;
                                        });
                                      }
                                    : null,
                              ),
                              Text('${heir.count}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16)),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () {
                                  setState(() {
                                    heir.count++;
                                  });
                                },
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _calculateAndShowResults,
                icon: const Icon(Icons.calculate_rounded),
                label: const Text('احسب الأنصبة الشرعية الآن',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 88),
          ],
        ),
      ),
    );
  }

  void _calculateAndShowResults() {
    final estateVal = double.tryParse(_estateController.text) ?? 100000.0;
    final results = InheritanceCalculatorService.calculate(
      heirs: _heirs,
      estateValue: estateVal,
    );

    final calc = InheritanceCalculation(
      id: const Uuid().v4(),
      title: _titleController.text.isEmpty
          ? 'تركة جديدة'
          : _titleController.text,
      date: DateTime.now(),
      estateValue: estateVal,
      results: results,
      notes: 'تم الحساب وفق الضوابط الشرعية والمذهبية المعتمدة.',
    );

    context.read<AppProvider>().addCalculation(calc);

    Navigator.pushNamed(context, '/calculation_detail', arguments: calc);
  }
}
