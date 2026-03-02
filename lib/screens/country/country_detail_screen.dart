import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/theme/text_styles.dart';

class CountryDetailScreen extends StatelessWidget {
  const CountryDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Country Insights')),
      body: const Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Democratic Rep. of Congo', style: AppTextStyles.boldTitle),
            SizedBox(height: 8),
            Text('Sub-Saharan Africa Region', style: AppTextStyles.bodyText),
            SizedBox(height: 32),
            Text('Current Risk Status', style: AppTextStyles.subTitle),
            // Placeholder for detailed country-specific surveillance data
          ],
        ),
      ),
    );
  }
}
