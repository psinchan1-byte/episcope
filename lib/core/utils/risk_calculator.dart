import 'dart:math';

class RiskCalculator {
  static double calculateInfectionRiskIndex(int cases, int population, double growthRate) {
    if (population == 0) return 0.0;
    // Normalized Risk Index Formula
    final riskIndex = (cases / population) * growthRate * 10000;
    return min(max(riskIndex, 0.0), 10.0); // Capped between 0 and 10
  }

  static String determineRiskLabel(double riskIndex) {
    if (riskIndex >= 8.0) return 'CRITICAL';
    if (riskIndex >= 5.0) return 'HIGH';
    if (riskIndex >= 2.0) return 'MODERATE';
    return 'LOW';
  }
}
