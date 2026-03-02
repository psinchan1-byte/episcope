import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import '../../core/theme/text_styles.dart';
import '../../models/country_model.dart';
import '../../models/disease_model.dart';
import '../../routes/app_routes.dart';
import 'widgets/global_risk_section.dart';
import 'widgets/travel_risk_checker.dart';
import 'widgets/high_alert_countries_section.dart';
import 'widgets/influential_diseases_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy analytical data for professional visualization
    final List<CountryModel> highAlertCountries = [
      CountryModel(id: '1', name: 'Democratic Rep. of Congo', region: 'Africa', activeOutbreaks: 12, riskRating: 'CRITICAL', pathogensPresent: ['Ebolavirus', 'Mpox']),
      CountryModel(id: '2', name: 'Brazil', region: 'South America', activeOutbreaks: 8, riskRating: 'HIGH', pathogensPresent: ['Dengue', 'Oropouche']),
      CountryModel(id: '3', name: 'Vietnam', region: 'Asia', activeOutbreaks: 5, riskRating: 'MODERATE', pathogensPresent: ['H5N1']),
    ];

    final List<DiseaseModel> influentialDiseases = [
      DiseaseModel(id: '1', name: 'SARS-CoV-2 (KP.3.1)', type: 'Virus', fatalityRate: '0.8%', activeCases: 42000, transmissionNodeCount: '85', regionsImpacted: ['Global']),
      DiseaseModel(id: '2', name: 'West Nile Virus', type: 'Virus', fatalityRate: '4.0%', activeCases: 1200, transmissionNodeCount: '55', regionsImpacted: ['North America']),
      DiseaseModel(id: '3', name: 'Cholera (O1 El Tor)', type: 'Bacteria', fatalityRate: '1.2%', activeCases: 8000, transmissionNodeCount: '65', regionsImpacted: ['Africa', 'Asia']),
      DiseaseModel(id: '4', name: 'Influenza A (H5N1)', type: 'Virus', fatalityRate: '50%+', activeCases: 45, transmissionNodeCount: '35', regionsImpacted: ['South Asia']),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Image.network(
          'https://api.episcope.org/v1/assets/logo-light.png',
          height: 32,
          errorBuilder: (context, error, stackTrace) => Text(AppStrings.appName.toUpperCase(), style: const TextStyle(letterSpacing: 2, fontWeight: FontWeight.w900, fontSize: 18)),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Badge(child: Icon(Icons.notifications_outlined, color: AppColors.textHeading)),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('DASHBOARD OVERVIEW', style: AppTextStyles.secondaryLabel),
            const SizedBox(height: 8),
            Text('Health Intelligence', style: AppTextStyles.boldTitle.copyWith(fontSize: 36, letterSpacing: -1.2)),
            const SizedBox(height: 32),
            
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: const GlobalRiskSection(
                worldRiskScore: 68.0,
                activeDiseases: 142,
                highRiskCountries: 42,
              ),
            ),
            
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Divider(height: 1, color: AppColors.border),
            ),
            
            const Text('HIGH ALERT ZONES', style: AppTextStyles.secondaryLabel),
            const SizedBox(height: 12),
            HighAlertCountriesSection(countries: highAlertCountries),
            
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Divider(height: 1, color: AppColors.border),
            ),
            
            const Text('PATHOGEN SURVEILLANCE', style: AppTextStyles.secondaryLabel),
            const SizedBox(height: 12),
            InfluentialDiseasesSection(diseases: influentialDiseases),
            
            const SizedBox(height: 80),
            Center(
              child: Text(
                'EPISCOPE SURVEILLANCE V3.2.1-RELEASE',
                style: AppTextStyles.secondaryLabel.copyWith(fontSize: 10, letterSpacing: 2),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
