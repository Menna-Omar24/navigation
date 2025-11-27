import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/utils/responsive.dart';
import '../../../../../core/utils/decoration_helper.dart';

class CategoryBadgeWidget extends StatelessWidget {
  final String category;

  const CategoryBadgeWidget({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final fontSize = Responsive.getFontSize(context, 18, 20, 22);
    final iconSize = isMobile
        ? AppDimensions.spacingXXLarge
        : AppDimensions.spacingXXXHuge;
    final categoryGradient = AppColors.getCategoryGradient(category);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile
            ? AppDimensions.spacingXXXHuge
            : AppDimensions.spacingGiant,
        vertical: isMobile
            ? AppDimensions.spacingXXLarge
            : AppDimensions.spacingXXXLarge,
      ),
      decoration: BoxDecoration(
        gradient: categoryGradient,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusXLarge),
        boxShadow: [
          BoxShadow(
            color: AppColors.purpleStar
                .withAlpha(AppDimensions.alphaSuperHigh),
            blurRadius: AppDimensions.shadowBlurXLarge,
            offset: const Offset(0, AppDimensions.shadowOffsetSmall),
            spreadRadius: AppDimensions.shadowSpreadSmall,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.category_rounded,
            color: AppColors.white,
            size: iconSize,
          ),
          SizedBox(
            width: isMobile
                ? AppDimensions.spacingXLarge
                : AppDimensions.spacingXXLarge,
          ),
          Text(
            category,
            style: TextStyle(
              color: AppColors.white,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}
