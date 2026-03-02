import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/theme/text_styles.dart';
import 'widgets/plan_safe_trip_section.dart';
import 'widgets/health_requirements_section.dart';
import 'widgets/risk_trend_forecast_section.dart';
import 'widgets/safety_checklist_section.dart';

class TravelPlannerScreen extends StatelessWidget {
  const TravelPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Travel Planner Assistant'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('HEALTH OPTIMIZATION', style: AppTextStyles.secondaryLabel),
            const SizedBox(height: 8),
            Text('Intelligent Planning', style: AppTextStyles.boldTitle.copyWith(fontSize: 36, letterSpacing: -1.2)),
            
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Divider(height: 1, color: AppColors.border),
            ),
            
            const PlanSafeTripSection(),
            
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Divider(height: 1, color: AppColors.border),
            ),
            
            const HealthRequirementsSection(),
            
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Divider(height: 1, color: AppColors.border),
            ),
            
            const RiskTrendForecastSection(),
            
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Divider(height: 1, color: AppColors.border),
            ),
            
            const SafetyChecklistSection(),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}
