import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/theme/text_styles.dart';

class DiseaseCard extends StatelessWidget {
  final String diseaseName;
  final String riskLevel;
  final String cases;
  final IconData icon;

  const DiseaseCard({
    super.key,
    required this.diseaseName,
    required this.riskLevel,
    required this.cases,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: AppColors.primary, size: 32),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (riskLevel == 'High') ? AppColors.highRisk.withOpacity(0.1) : AppColors.secondaryTeal.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  riskLevel,
                  style: TextStyle(
                    color: (riskLevel == 'High') ? AppColors.highRisk : AppColors.secondaryTeal,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(diseaseName, style: AppTextStyles.cardTitle),
          const SizedBox(height: 4),
          Text('$cases active cases recorded', style: AppTextStyles.secondaryLabel),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: (riskLevel == 'High') ? 0.8 : 0.3,
            backgroundColor: AppColors.border,
            valueColor: AlwaysStoppedAnimation<Color>(
              (riskLevel == 'High') ? AppColors.highRisk : AppColors.secondaryTeal,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }
}
