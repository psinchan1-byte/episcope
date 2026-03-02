import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/theme/text_styles.dart';

class HealthRequirementsSection extends StatelessWidget {
  const HealthRequirementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Vaccination & Health Requirements', style: AppTextStyles.subTitle),
            const SizedBox(height: 20),
            _buildRequirementList('Required Vaccines', [
              'Yellow Fever (Proof required for entry)',
              'Meningococcal Meningitis (High seasons)'
            ]),
            const SizedBox(height: 16),
            _buildRequirementList('Recommended Vaccines', [
              'Hepatitis A & B',
              'Typhoid',
              'Tetanus Booster'
            ]),
            const SizedBox(height: 16),
            _buildRequirement('Entry Restrictions', 'No active PCR mandate, but randomized screening at port of arrival.'),
            const SizedBox(height: 16),
            _buildRequirement('Health Advisory', 'Drink only bottled water and use insect repellent to avoid vector-borne risks.'),
          ],
        ),
      ),
    );
  }

  Widget _buildRequirementList(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primary)),
        const SizedBox(height: 8),
        ...items.map((e) => Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Expanded(child: Text(e, style: AppTextStyles.bodyText.copyWith(fontSize: 14))),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildRequirement(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primary)),
        const SizedBox(height: 4),
        Text(description, style: AppTextStyles.bodyText.copyWith(fontSize: 14)),
      ],
    );
  }
}
