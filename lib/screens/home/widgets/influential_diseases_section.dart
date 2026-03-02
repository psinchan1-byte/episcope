import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../models/disease_model.dart';
import '../../../routes/app_routes.dart';

class InfluentialDiseasesSection extends StatelessWidget {
  final List<DiseaseModel> diseases;

  const InfluentialDiseasesSection({super.key, required this.diseases});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 600;
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isMobile ? 1 : 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: isMobile ? 2.2 : 1.25,
              ),
              itemCount: diseases.length,
              itemBuilder: (context, index) {
                final disease = diseases[index];
                final score = int.tryParse(disease.transmissionNodeCount) ?? 45;
                final spreadColor = _getSpreadColor(score);
                
                return InkWell(
                  onTap: () => Navigator.pushNamed(context, AppRoutes.diseaseDetail, arguments: disease.id),
                  child: Card(
                    elevation: 2,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: AppColors.border, width: 1),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 0, left: 0, right: 0,
                          child: Container(height: 4, color: spreadColor),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      disease.name.toUpperCase(),
                                      style: AppTextStyles.cardTitle.copyWith(
                                        fontSize: 15, 
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.5,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  _buildMiniSparkline(spreadColor),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'INDEX: $score',
                                        style: AppTextStyles.secondaryLabel.copyWith(
                                          fontWeight: FontWeight.w900,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      _buildTrendIndicator(score),
                                    ],
                                  ),
                                  Text(
                                    disease.fatalityRate,
                                    style: AppTextStyles.secondaryLabel.copyWith(
                                      color: AppColors.textSecondary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              _buildInfluenceBar(score.toDouble()),
                              const Spacer(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildCompactMetric('OUTBREAKS', disease.id == '1' ? '142' : '15', Icons.share_location),
                                  _buildCompactMetric('VECTORS', 'AIR/WATER', Icons.coronavirus_outlined),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildMiniSparkline(Color color) {
    return SizedBox(
      height: 18,
      width: 40,
      child: CustomPaint(
        painter: _SparklinePainter(color),
      ),
    );
  }

  Widget _buildCompactMetric(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 10, color: AppColors.textSecondary),
            const SizedBox(width: 4),
            Text(value, style: AppTextStyles.secondaryLabel.copyWith(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.textHeading)),
          ],
        ),
        Text(label, style: AppTextStyles.secondaryLabel.copyWith(fontSize: 9, color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildTrendIndicator(int score) {
    final bool isUp = score > 60;
    final bool isStable = score > 40 && score <= 60;
    
    return Row(
      children: [
        Icon(
          isUp ? Icons.trending_up : (isStable ? Icons.trending_flat : Icons.trending_down),
          size: 14,
          color: isUp ? AppColors.highRisk : (isStable ? AppColors.moderateRisk : AppColors.lowRisk),
        ),
        const SizedBox(width: 4),
        Text(
          isUp ? 'UP' : (isStable ? 'STB' : 'DWN'),
          style: AppTextStyles.secondaryLabel.copyWith(
            fontWeight: FontWeight.w900,
            fontSize: 10,
            color: isUp ? AppColors.highRisk : (isStable ? AppColors.moderateRisk : AppColors.lowRisk),
          ),
        ),
      ],
    );
  }

  Widget _buildInfluenceBar(double score) {
    return LinearProgressIndicator(
      value: score / 100,
      minHeight: 6,
      backgroundColor: AppColors.border,
      valueColor: AlwaysStoppedAnimation<Color>(_getSpreadColor(score.toInt())),
      borderRadius: BorderRadius.circular(3),
    );
  }

  Color _getSpreadColor(int score) {
    if (score >= 80) return AppColors.highRisk;
    if (score >= 50) return AppColors.moderateRisk;
    return AppColors.secondaryTeal;
  }
}

class _SparklinePainter extends CustomPainter {
  final Color color;
  _SparklinePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.lineTo(size.width * 0.2, size.height * 0.4);
    path.lineTo(size.width * 0.4, size.height * 0.8);
    path.lineTo(size.width * 0.6, size.height * 0.2);
    path.lineTo(size.width * 0.8, size.height * 0.5);
    path.lineTo(size.width, size.height * 0.3);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
