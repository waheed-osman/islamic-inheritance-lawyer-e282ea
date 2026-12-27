import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/heir_model.dart';
import '../models/legal_deadline_model.dart';
import '../models/legal_inquiry_model.dart';

class StorageService {
  static const String _kCalculationsKey = 'saved_calculations';
  static const String _kDeadlinesKey = 'saved_deadlines';
  static const String _kInquiriesKey = 'saved_inquiries';

  // Calculations
  static Future<List<InheritanceCalculation>> getCalculations() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_kCalculationsKey);
    if (data == null) return [];
    final List decoded = jsonDecode(data);
    return decoded.map((e) => InheritanceCalculation.fromJson(e)).toList();
  }

  static Future<void> saveCalculation(InheritanceCalculation calc) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getCalculations();
    list.insert(0, calc);
    await prefs.setString(
        _kCalculationsKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  static Future<void> deleteCalculation(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getCalculations();
    list.removeWhere((e) => e.id == id);
    await prefs.setString(
        _kCalculationsKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  // Deadlines
  static Future<List<LegalDeadline>> getDeadlines() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_kDeadlinesKey);
    if (data == null) return _defaultDeadlines();
    final List decoded = jsonDecode(data);
    return decoded.map((e) => LegalDeadline.fromJson(e)).toList();
  }

  static Future<void> saveDeadline(LegalDeadline deadline) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getDeadlines();
    list.insert(0, deadline);
    await prefs.setString(
        _kDeadlinesKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  static Future<void> updateDeadline(LegalDeadline deadline) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getDeadlines();
    final index = list.indexWhere((e) => e.id == deadline.id);
    if (index != -1) {
      list[index] = deadline;
      await prefs.setString(
          _kDeadlinesKey, jsonEncode(list.map((e) => e.toJson()).toList()));
    }
  }

  static Future<void> deleteDeadline(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getDeadlines();
    list.removeWhere((e) => e.id == id);
    await prefs.setString(
        _kDeadlinesKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  // Inquiries
  static Future<List<LegalInquiry>> getInquiries() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_kInquiriesKey);
    if (data == null) return _defaultInquiries();
    final List decoded = jsonDecode(data);
    return decoded.map((e) => LegalInquiry.fromJson(e)).toList();
  }

  static Future<void> saveInquiry(LegalInquiry inquiry) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getInquiries();
    list.insert(0, inquiry);
    await prefs.setString(
        _kInquiriesKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  static List<LegalDeadline> _defaultDeadlines() {
    final now = DateTime.now();
    return [
      LegalDeadline(
        id: 'd1',
        title: 'طعن في حكم قسمة تركة',
        caseNumber: '1042/2024',
        deadlineDate: now.add(const Duration(days: 4)),
        notes: 'ميعاد الطعن بالاستئناف خلال 30 روز من تاريخ النطق بالحكم.',
      ),
      LegalDeadline(
        id: 'd2',
        title: 'اعتراض على قائمة المخلف',
        caseNumber: '89/2025',
        deadlineDate: now.add(const Duration(days: 15)),
        notes: 'تقديم الاعتراضات أمام محكمة الأسرة المختصة.',
      ),
    ];
  }

  static List<LegalInquiry> _defaultInquiries() {
    return [
      LegalInquiry(
        id: 'q1',
        question: 'ما حكم الميراث إذا توفي الابن في حياة أبيه وترك أولاداً؟',
        details: 'توفي والدي ولدي أخ متوفى قبله وله أطفال أبناء وبنات.',
        category: 'ابن الابن',
        date: DateTime.now().subtract(Duration(days: 2)),
        answer: 'ينزل أبناء الابن المتوفى منزلة أبيهم في أخذ حظه بالوصية الواجبة أو بحسب الأحكام المقررة.',
      ),
    ];
  }
}
