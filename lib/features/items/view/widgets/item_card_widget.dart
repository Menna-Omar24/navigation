import 'package:flutter/material.dart';
import '../../model/item.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/item_icon_helper.dart';
import '../../../../core/utils/decoration_helper.dart';

class ItemCardWidget extends StatelessWidget {
  final Item item;
  final VoidCallback onTap;

  const ItemCardWidget({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final padding = isMobile
        ? AppDimensions.cardPaddingMobile
        : AppDimensions.cardPaddingTablet;
    final avatarSize = isMobile
        ? AppDimensions.avatarSizeMobile
        : AppDimensions.avatarSizeTablet;
    final titleSize = Responsive.getFontSize(context, 19, 21, 23);
    final descSize = Responsive.getFontSize(context, 15, 16, 17);

    return Container(
      margin: EdgeInsets.only(
        bottom: isMobile
            ? AppDimensions.spacingHuge
            : AppDimensions.spacingXXLarge,
      ),
      decoration: DecorationHelper.getCardDecoration(),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
          splashColor: AppColors.gradClrLeft
              .withAlpha(AppDimensions.alphaMedium),
          highlightColor: AppColors.gradClrLeft
              .withAlpha(AppDimensions.alphaVeryLow),
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Row(
              children: [
                _buildIcon(avatarSize),
                SizedBox(
                  width: isMobile
                      ? AppDimensions.spacingHuge
                      : AppDimensions.spacingXXLarge,
                ),
                Expanded(
                  child: _buildContent(titleSize, descSize, isMobile),
                ),
                SizedBox(
                  width: isMobile
                      ? AppDimensions.spacingXLarge
                      : AppDimensions.spacingXXXLarge,
                ),
                _buildArrowIcon(isMobile),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(double size) {
    final categoryGradient = AppColors.getCategoryGradient(item.category);
    final icon = ItemIconHelper.getIconForItem(item);

    return Container(
      width: size,
      height: size,
      decoration: DecorationHelper.getIconCircleDecoration(
        categoryGradient,
        AppDimensions.borderWidthThick,
      ),
      child: Center(
        child: Icon(
          icon,
          color: AppColors.white,
          size: size * 0.45,
        ),
      ),
    );
  }

  Widget _buildContent(double titleSize, double descSize, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: titleSize,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.2,
            height: 1.2,
          ),
        ),
        SizedBox(
          height: isMobile
              ? AppDimensions.spacingSmall
              : AppDimensions.spacingLarge,
        ),
        Text(
          item.description,
          maxLines: isMobile ? 2 : 3,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: descSize,
            height: 1.5,
            letterSpacing: 0.1,
          ),
        ),
        SizedBox(
          height: isMobile
              ? AppDimensions.spacingXLarge
              : AppDimensions.spacingXXLarge,
        ),
        Wrap(
          spacing: AppDimensions.spacingLarge,
          runSpacing: AppDimensions.spacingSmall,
          children: [
            _buildCategoryBadge(isMobile),
            _buildDate(isMobile),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryBadge(bool isMobile) {
    final categoryGradient = AppColors.getCategoryGradient(item.category);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile
            ? AppDimensions.spacingXLarge
            : AppDimensions.spacingXXLarge,
        vertical: isMobile
            ? AppDimensions.spacingSmall
            : AppDimensions.spacingMedium,
      ),
      decoration: DecorationHelper.getCategoryBadgeDecoration(categoryGradient),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.category_rounded,
            size: isMobile
                ? AppDimensions.iconSizeMedium
                : AppDimensions.iconSizeLarge,
            color: AppColors.white,
          ),
          SizedBox(
            width: isMobile
                ? AppDimensions.spacingXSmall
                : AppDimensions.spacingSmall,
          ),
          Text(
            item.category,
            style: TextStyle(
              color: AppColors.white,
              fontSize: isMobile ? 11 : 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDate(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile
            ? AppDimensions.spacingLarge
            : AppDimensions.spacingXLarge,
        vertical: isMobile
            ? AppDimensions.spacingSmall
            : AppDimensions.spacingMedium,
      ),
      decoration: BoxDecoration(
        color: AppColors.white.withAlpha(AppDimensions.alphaVeryLow),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.calendar_today_rounded,
            size: isMobile
                ? AppDimensions.iconSizeSmall
                : AppDimensions.spacingXXLarge,
            color: AppColors.textSecondary,
          ),
          SizedBox(
            width: isMobile
                ? AppDimensions.spacingXSmall
                : AppDimensions.spacingSmall,
          ),
          Text(
            item.date,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: isMobile ? 11 : 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArrowIcon(bool isMobile) {
    return Icon(
      Icons.arrow_forward_ios_rounded,
      color: AppColors.gradClrRight,
      size: isMobile
          ? AppDimensions.spacingXXXLarge
          : AppDimensions.spacingHuge,
    );
  }
}
