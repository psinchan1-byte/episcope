import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/theme/text_styles.dart';

class GlobalRiskSection extends StatelessWidget {
  final double worldRiskScore; // 0.0 to 100.0
  final int activeDiseases;
  final int highRiskCountries;

  const GlobalRiskSection({
    super.key,
    required this.worldRiskScore,
    required this.activeDiseases,
    required this.highRiskCountries,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          elevation: 4,
          shadowColor: AppColors.primary.withOpacity(0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: Colors.white, width: 2),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GLOBAL RISK VELOCITY',
                        style: AppTextStyles.secondaryLabel.copyWith(
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Jurisdictional aggregate of active transmission nodes.',
                        style: AppTextStyles.bodyText.copyWith(fontSize: 14, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: worldRiskScore / 100),
                  duration: const Duration(milliseconds: 1500),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 100,
                          width: 100,
                          child: ShaderMask(
                            shaderCallback: (rect) {
                              return LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppColors.primary.withOpacity(0.2),
                                  AppColors.primary,
                                ],
                              ).createShader(rect);
                            },
                            child: CircularProgressIndicator(
                              value: value,
                              strokeWidth: 12,
                              backgroundColor: AppColors.border.withOpacity(0.3),
                              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                              strokeCap: StrokeCap.round,
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${(value * 100).toInt()}',
                              style: AppTextStyles.boldTitle.copyWith(fontSize: 32, letterSpacing: -1.5),
                            ),
                            Text(
                              'INDEX',
                              style: AppTextStyles.secondaryLabel.copyWith(fontSize: 9, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _buildLargeStatCard(
                'ACTIVE PATHOGENS',
                activeDiseases.toString(),
                Icons.radar_outlined,
                AppColors.primary,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _buildLargeStatCard(
                'ALERT JURISDICTIONS',
                highRiskCountries.toString(),
                Icons.warning_amber_rounded,
                AppColors.highRisk,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLargeStatCard(String label, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(28.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 20),
            Text(value, style: AppTextStyles.boldTitle.copyWith(fontSize: 34, letterSpacing: -1)),
            const SizedBox(height: 4),
            Text(label, style: AppTextStyles.secondaryLabel.copyWith(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
          ],
        ),
      ),
    );
  }
}
