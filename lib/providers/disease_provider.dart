import 'package:flutter/material.dart';
import '../models/disease_model.dart';
import '../services/disease_service.dart';

class DiseaseProvider with ChangeNotifier {
  final DiseaseService _service = DiseaseService();
  List<DiseaseModel> _diseases = [];
  bool _isLoading = false;

  List<DiseaseModel> get diseases => _diseases;
  bool get isLoading => _isLoading;

  Future<void> fetchDiseases() async {
    _isLoading = true;
    _diseases = await _service.fetchActivePathogens();
    _isLoading = false;
    notifyListeners();
  }
}
