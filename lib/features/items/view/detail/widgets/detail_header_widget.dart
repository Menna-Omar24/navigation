import 'package:flutter/material.dart';
import '../../../model/item.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/utils/responsive.dart';
import '../../../../../core/utils/item_icon_helper.dart';
import '../../../../../core/utils/decoration_helper.dart';

class DetailHeaderWidget extends StatelessWidget {
  final Item item;

  const DetailHeaderWidget({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final avatarSize = isMobile
        ? AppDimensions.avatarSizeDetailMobile
        : AppDimensions.avatarSizeDetailTablet;
    final titleSize = Responsive.getFontSize(context, 32, 36, 40);
    final iconSize = Responsive.getFontSize(context, 56, 80, 100);
    final categoryGradient = AppColors.getCategoryGradient(item.category);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isMobile
            ? AppDimensions.headerPaddingMobile
            : AppDimensions.headerPaddingTablet,
        horizontal: Responsive.getPadding(context),
      ),
      decoration: DecorationHelper.getHeaderDecoration(),
      child: Column(
        children: [
          Container(
            width: avatarSize,
            height: avatarSize,
            decoration: DecorationHelper.getDetailIconCircleDecoration(
              categoryGradient,
            ),
            child: Center(
              child: Icon(
                ItemIconHelper.getIconForItem(item),
                color: AppColors.white,
                size: iconSize,
              ),
            ),
          ),
          SizedBox(
            height: isMobile
                ? AppDimensions.spacingGiant
                : AppDimensions.spacingXGiant,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? AppDimensions.spacingXXXHuge : 0,
            ),
            child: Text(
              item.title,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: titleSize,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.6,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
