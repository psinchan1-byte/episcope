import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/theme/text_styles.dart';
import '../home/widgets/travel_risk_checker.dart';

class TravelRiskScreen extends StatelessWidget {
  const TravelRiskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Travel Risk Intelligence'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             const Text('TRANSIT SAFETY', style: AppTextStyles.secondaryLabel),
             const SizedBox(height: 8),
             Text('Cross-Border Analysis', style: AppTextStyles.boldTitle.copyWith(fontSize: 36, letterSpacing: -1.2)),
             
             const Padding(
               padding: EdgeInsets.symmetric(vertical: 32),
               child: Divider(height: 1, color: AppColors.border),
             ),
             
             const TravelRiskChecker(),
             
             const Padding(
               padding: EdgeInsets.symmetric(vertical: 40),
               child: Divider(height: 1, color: AppColors.border),
             ),
             
             Card(
              elevation: 4,
              shadowColor: AppColors.primary.withOpacity(0.05),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: AppColors.border, width: 1),
              ),
              child: Padding(
                padding: const EdgeInsets.all(28.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('RISK METHODOLOGY', style: AppTextStyles.secondaryLabel.copyWith(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 12),
                    Text(
                      'This analysis combines local transmission velocity with jurisdictional containment strength to provide a high-fidelity risk rating for travelers.',
                      style: AppTextStyles.bodyText.copyWith(color: AppColors.textSecondary, fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
