import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/theme/text_styles.dart';

class NetworkGraphScreen extends StatelessWidget {
  const NetworkGraphScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.black, // Darker for high contrast graph
      appBar: AppBar(title: const Text('Transmission Network'), backgroundColor: Colors.black),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.hub_outlined, color: AppColors.primary, size: 120),
            const SizedBox(height: 48),
            Text('Active Network Map Rendering...', style: AppTextStyles.subTitle.copyWith(color: AppColors.primary)),
            const SizedBox(height: 12),
            const Text('Processing node connections and transmission weights.', style: AppTextStyles.bodyText),
             const SizedBox(height: 64),
             const CircularProgressIndicator(color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
