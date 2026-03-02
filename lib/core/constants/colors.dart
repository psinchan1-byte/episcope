import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2563EB); // Deep blue for active elements
  static const Color secondaryTeal = Color(0xFF14B8A6); // Soft teal for highlights
  static const Color lowRisk = Color(0xFF16A34A); // Green
  static const Color moderateRisk = Color(0xFFF59E0B); // Amber
  static const Color highRisk = Color(0xFFEF4444); // Red
  static const Color criticalRisk = Color(0xFFB91C1C); // Dark Red
  
  static const Color background = Color(0xFFF8FAFC); // Soft neutral grey
  static const Color surface = Colors.white; // Pure white for cards
  static const Color textBody = Color(0xFF334155); // Neutral dark grey
  static const Color textSecondary = Color(0xFF64748B); // Muted grey
  static const Color textHeading = Color(0xFF0F172A); // Almost black for headings
  static const Color border = Color(0xFFE2E8F0); // Light slate border for cards
  
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF818CF8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient riskGradient = LinearGradient(
    colors: [Color(0xFFFACC15), Color(0xFFF97316), Color(0xFFEF4444)],
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
  );
}
