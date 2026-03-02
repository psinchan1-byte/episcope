import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../models/country_model.dart';
import '../../../routes/app_routes.dart';

class HighAlertCountriesSection extends StatelessWidget {
  final List<CountryModel> countries;

  const HighAlertCountriesSection({super.key, required this.countries});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: countries.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final country = countries[index];
            return InkWell(
              onTap: () => Navigator.pushNamed(context, AppRoutes.countryDetail, arguments: country.id),
              child: Card(
                elevation: 2,
                shadowColor: AppColors.primary.withOpacity(0.05),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: AppColors.border, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    children: [
                      _buildRiskIcon(country.riskRating),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              country.name.toUpperCase(), 
                              style: AppTextStyles.cardTitle.copyWith(
                                fontWeight: FontWeight.w900, 
                                fontSize: 16, 
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${country.activeOutbreaks} ACTIVE OUTBREAKS',
                              style: AppTextStyles.secondaryLabel.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      _buildRiskBadge(country.riskRating),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRiskIcon(String risk) {
    Color color = AppColors.secondaryTeal;
    IconData icon = Icons.check_circle_outline;

    if (risk == 'CRITICAL') { color = AppColors.criticalRisk; icon = Icons.warning_rounded; }
    else if (risk == 'HIGH') { color = AppColors.highRisk; icon = Icons.report_problem_outlined; }
    else if (risk == 'MODERATE') { color = AppColors.moderateRisk; icon = Icons.info_outline; }
    else if (risk == 'LOW') { color = AppColors.lowRisk; icon = Icons.check_circle_outline; }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Widget _buildRiskBadge(String risk) {
    Color color = AppColors.secondaryTeal;
    if (risk == 'CRITICAL') color = AppColors.criticalRisk;
    else if (risk == 'HIGH') color = AppColors.highRisk;
    else if (risk == 'MODERATE') color = AppColors.moderateRisk;
    else if (risk == 'LOW') color = AppColors.lowRisk;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Text(
        risk,
        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 0.5),
      ),
    );
  }
}
