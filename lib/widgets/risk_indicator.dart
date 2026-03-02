import 'package:flutter/material.dart';
import '../core/constants/colors.dart';

class RiskIndicator extends StatelessWidget {
  final double riskLevel; // From 0.0 to 1.0

  const RiskIndicator({super.key, required this.riskLevel});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 12,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: riskLevel.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: AppColors.riskGradient,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}
