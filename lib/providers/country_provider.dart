import 'package:flutter/material.dart';
import '../models/country_model.dart';

class CountryProvider with ChangeNotifier {
  List<CountryModel> _countries = [];
  bool _isLoading = false;

  List<CountryModel> get countries => _countries;
  bool get isLoading => _isLoading;

  Future<void> fetchCountries() async {
    _isLoading = true;
    notifyListeners();
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));
    _countries = [
      CountryModel(id: '1', name: 'Brazil', region: 'South America', activeOutbreaks: 4, riskRating: 'HIGH', pathogensPresent: ['SARS-CoV-2']),
      CountryModel(id: '2', name: 'Dem. Rep. of Congo', region: 'Africa', activeOutbreaks: 9, riskRating: 'CRITICAL', pathogensPresent: ['Ebolavirus', 'Marburg']),
    ];
    _isLoading = false;
    notifyListeners();
  }
}
