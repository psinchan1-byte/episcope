import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/theme/text_styles.dart';

class DiseaseDetailScreen extends StatelessWidget {
  const DiseaseDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Pathogen Dynamics')),
      body: const Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SARS-CoV-2 (Wuhan-Hu-1)', style: AppTextStyles.boldTitle),
            SizedBox(height: 8),
            Text('Betacoronavirus genus, subgenus Sarbecovirus', style: AppTextStyles.bodyText),
            SizedBox(height: 32),
            Text('Genetic Lineage Insights', style: AppTextStyles.subTitle),
            // Placeholder for genomic sequencing and transmission velocity data
          ],
        ),
      ),
    );
  }
}
