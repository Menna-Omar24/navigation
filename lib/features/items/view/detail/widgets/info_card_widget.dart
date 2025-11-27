import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/utils/responsive.dart';

class InfoCardWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final LinearGradient gradient;

  const InfoCardWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final padding = isMobile
        ? AppDimensions.descriptionPaddingMobile
        : AppDimensions.descriptionPaddingTablet;
    final iconSize = Responsive.getFontSize(context, 36, 40, 44);
    final labelSize = Responsive.getFontSize(context, 14, 15, 16);
    final valueSize = Responsive.getFontSize(context, 22, 24, 26);

    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
        boxShadow: [
          BoxShadow(
            color: AppColors.purpleStar
                .withAlpha(AppDimensions.alphaSuperHigh),
            blurRadius: AppDimensions.shadowBlurXXLarge,
            offset: const Offset(0, AppDimensions.shadowOffsetXXLarge),
            spreadRadius: AppDimensions.shadowSpreadSmall,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(
              isMobile
                  ? AppDimensions.spacingXXLarge
                  : AppDimensions.spacingXXXLarge,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.white.withAlpha(AppDimensions.alphaVeryHigh),
                  AppColors.white.withAlpha(AppDimensions.alphaLow),
                ],
              ),
              borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(AppDimensions.alphaHigh),
                  blurRadius: AppDimensions.shadowBlurLarge,
                  offset: const Offset(0, AppDimensions.shadowOffsetMedium),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: AppColors.white,
              size: iconSize,
            ),
          ),
          SizedBox(
            height: isMobile
                ? AppDimensions.spacingXHuge
                : AppDimensions.spacingXXXHuge,
          ),
          Text(
            label,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: labelSize,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
          SizedBox(
            height: isMobile
                ? AppDimensions.spacingLarge
                : AppDimensions.spacingXLarge,
          ),
          Text(
            value,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: valueSize,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
