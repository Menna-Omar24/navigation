import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/utils/responsive.dart';
import '../../../../../core/utils/decoration_helper.dart';

class DescriptionSectionWidget extends StatelessWidget {
  final String description;

  const DescriptionSectionWidget({
    super.key,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final titleSize = Responsive.getFontSize(context, 24, 26, 28);
    final descSize = Responsive.getFontSize(context, 16, 17, 18);
    final padding = isMobile
        ? AppDimensions.descriptionPaddingMobile
        : AppDimensions.descriptionPaddingTablet;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: AppDimensions.spacingSmall,
              height: isMobile
                  ? AppDimensions.spacingGiant
                  : AppDimensions.spacingXGiant,
              decoration: BoxDecoration(
                gradient: AppColors.getPrimaryGradient(),
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.gradClrLeft
                        .withAlpha(AppDimensions.alphaSuperHigh),
                    blurRadius: AppDimensions.shadowBlurLarge,
                    offset: const Offset(0, AppDimensions.shadowOffsetSmall),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: isMobile
                  ? AppDimensions.spacingHuge
                  : AppDimensions.spacingXHuge,
            ),
            Text(
              AppStrings.description,
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        SizedBox(
          height: isMobile
              ? AppDimensions.spacingXXXHuge
              : AppDimensions.spacingGiant,
        ),
        Container(
          padding: EdgeInsets.all(padding),
          decoration: DecorationHelper.getDescriptionBoxDecoration(),
          child: Text(
            description,
            style: TextStyle(
              fontSize: descSize,
              height: 1.8,
              color: AppColors.textSecondary,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ],
    );
  }
}
