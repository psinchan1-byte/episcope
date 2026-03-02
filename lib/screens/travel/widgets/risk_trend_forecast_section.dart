import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/theme/text_styles.dart';

class RiskTrendForecastSection extends StatelessWidget {
  const RiskTrendForecastSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Risk Trend Forecast', style: AppTextStyles.subTitle),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPlaceholderChart(),
                const SizedBox(height: 16),
                const Text(
                  'Risk index projected to increase by 8.4% in the next 14 days based on transmission velocity forecasting.',
                  style: AppTextStyles.bodyText,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceholderChart() {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.show_chart, color: AppColors.primary, size: 48),
            const SizedBox(height: 8),
            Text('30-Day Risk Projection Map', style: AppTextStyles.labelText.copyWith(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
