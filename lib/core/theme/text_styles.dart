import 'package:flutter/material.dart';
import '../constants/colors.dart';

class AppTextStyles {
  static const String fontFamily = 'Inter';

  static const TextStyle extraBoldTitle = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w900,
    color: AppColors.primary,
    fontFamily: fontFamily,
    letterSpacing: -0.5,
  );

  static const TextStyle boldTitle = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textHeading,
    fontFamily: fontFamily,
    letterSpacing: -0.5,
  );

  static const TextStyle subTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textHeading,
    fontFamily: fontFamily,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textHeading,
    fontFamily: fontFamily,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textBody,
    fontFamily: fontFamily,
    height: 1.5,
  );

  static const TextStyle labelText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textBody,
    fontFamily: fontFamily,
  );

  static const TextStyle secondaryLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    fontFamily: fontFamily,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    fontFamily: fontFamily,
  );
}
