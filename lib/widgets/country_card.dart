import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/theme/text_styles.dart';

class CountryCard extends StatelessWidget {
  final String title;
  final String count;
  final String risk;
  final IconData icon;

  const CountryCard({
    super.key,
    required this.title,
    required this.count,
    required this.risk,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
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
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 28),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.cardTitle),
                const SizedBox(height: 4),
                Text('Ongoing Outbreaks: $count', style: AppTextStyles.secondaryLabel),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                risk,
                style: TextStyle(
                  color: (risk == 'CRITICAL') ? AppColors.criticalRisk : AppColors.moderateRisk,
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Icon(Icons.trending_up, color: (risk == 'CRITICAL') ? AppColors.criticalRisk : AppColors.moderateRisk, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}
