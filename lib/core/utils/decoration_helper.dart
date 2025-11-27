import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

class DecorationHelper {
  static BoxDecoration getCardDecoration() {
    return BoxDecoration(
      color: AppColors.lightBg.withAlpha(AppDimensions.alphaCard),
      borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
      border: Border.all(
        color: AppColors.gradClrLeft.withAlpha(AppDimensions.alphaExtraHigh),
        width: AppDimensions.borderWidth,
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.gradClrLeft.withAlpha(AppDimensions.alphaVeryHigh),
          blurRadius: AppDimensions.shadowBlurXXLarge,
          offset: const Offset(0, AppDimensions.shadowOffsetXXLarge),
        ),
      ],
    );
  }

  static BoxDecoration getDescriptionBoxDecoration() {
    return BoxDecoration(
      color: AppColors.lightBg.withAlpha(AppDimensions.alphaCard),
      borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
      border: Border.all(
        color: AppColors.gradClrLeft.withAlpha(AppDimensions.alphaExtraHigh),
        width: AppDimensions.borderWidth,
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.gradClrLeft.withAlpha(AppDimensions.alphaVeryHigh),
          blurRadius: AppDimensions.shadowBlurXXXLarge,
          offset: const Offset(0, AppDimensions.shadowOffsetXXXLarge),
        ),
      ],
    );
  }

  static BoxDecoration getHeaderDecoration() {
    return BoxDecoration(
      color: AppColors.lightBg.withAlpha(AppDimensions.alphaCard),
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(AppDimensions.borderRadiusHeader),
        bottomRight: Radius.circular(AppDimensions.borderRadiusHeader),
      ),
      border: Border.all(
        color: AppColors.gradClrLeft.withAlpha(AppDimensions.alphaExtraHigh),
        width: AppDimensions.borderWidth,
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.gradClrLeft.withAlpha(AppDimensions.alphaVeryHigh),
          blurRadius: AppDimensions.shadowBlurXXLarge,
          offset: const Offset(0, AppDimensions.shadowOffsetXXLarge),
        ),
      ],
    );
  }

  static BoxDecoration getCategoryBadgeDecoration(LinearGradient gradient) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withAlpha(AppDimensions.alphaHigh),
          blurRadius: AppDimensions.shadowBlurSmall,
          offset: const Offset(0, AppDimensions.shadowOffsetSmall),
        ),
      ],
    );
  }

  static BoxDecoration getIconCircleDecoration(
    LinearGradient gradient,
    double borderWidth,
  ) {
    return BoxDecoration(
      gradient: gradient,
      shape: BoxShape.circle,
      border: Border.all(
        color: AppColors.white.withAlpha(AppDimensions.alphaUltraHigh),
        width: borderWidth,
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.purpleStar.withAlpha(AppDimensions.alphaUltraHigh),
          blurRadius: AppDimensions.shadowBlurLarge,
          offset: const Offset(0, AppDimensions.shadowOffsetLarge),
        ),
      ],
    );
  }

  static BoxDecoration getDetailIconCircleDecoration(LinearGradient gradient) {
    return BoxDecoration(
      gradient: gradient,
      shape: BoxShape.circle,
      border: Border.all(
        color: AppColors.white.withAlpha(AppDimensions.alphaMax),
        width: AppDimensions.borderWidthExtraThick,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withAlpha(AppDimensions.alphaMax),
          blurRadius: AppDimensions.shadowBlurHuge,
          offset: const Offset(0, AppDimensions.shadowOffsetXHuge),
          spreadRadius: AppDimensions.shadowSpreadMedium,
        ),
      ],
    );
  }
}

