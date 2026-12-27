import 'package:flutter/material.dart';
import '../models/heir_model.dart';
import '../models/legal_deadline_model.dart';
import '../models/legal_inquiry_model.dart';
import '../services/storage_service.dart';

class AppProvider extends ChangeNotifier {
  int _currentIndex = 0;
  List<InheritanceCalculation> _calculations = [];
  List<LegalDeadline> _deadlines = [];
  List<LegalInquiry> _inquiries = [];
  bool _isLoading = false;

  int get currentIndex => _currentIndex;
  List<InheritanceCalculation> get calculations => _calculations;
  List<LegalDeadline> get deadlines => _deadlines;
  List<LegalInquiry> get inquiries => _inquiries;
  bool get isLoading => _isLoading;

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  Future<void> loadAllData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _calculations = await StorageService.getCalculations();
      _deadlines = await StorageService.getDeadlines();
      _inquiries = await StorageService.getInquiries();
    } catch (_) {}

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addCalculation(InheritanceCalculation calc) async {
    await StorageService.saveCalculation(calc);
    _calculations = await StorageService.getCalculations();
    notifyListeners();
  }

  Future<void> deleteCalculation(String id) async {
    await StorageService.deleteCalculation(id);
    _calculations = await StorageService.getCalculations();
    notifyListeners();
  }

  Future<void> addDeadline(LegalDeadline deadline) async {
    await StorageService.saveDeadline(deadline);
    _deadlines = await StorageService.getDeadlines();
    notifyListeners();
  }

  Future<void> updateDeadline(LegalDeadline deadline) async {
    await StorageService.updateDeadline(deadline);
    _deadlines = await StorageService.getDeadlines();
    notifyListeners();
  }

  Future<void> deleteDeadline(String id) async {
    await StorageService.deleteDeadline(id);
    _deadlines = await StorageService.getDeadlines();
    notifyListeners();
  }

  Future<void> addInquiry(LegalInquiry inquiry) async {
    await StorageService.saveInquiry(inquiry);
    _inquiries = await StorageService.getInquiries();
    notifyListeners();
  }
}
