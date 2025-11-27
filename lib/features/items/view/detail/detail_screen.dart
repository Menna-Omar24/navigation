import 'package:flutter/material.dart';
import '../../model/item.dart';
import '../../../../core/widgets/gradient_app_bar.dart';
import '../../../../core/widgets/starry_background.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/utils/responsive.dart';
import 'widgets/detail_header_widget.dart';
import 'widgets/category_badge_widget.dart';
import 'widgets/description_section_widget.dart';
import 'widgets/info_card_widget.dart';

class DetailScreen extends StatelessWidget {
  final Item item;

  const DetailScreen({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.getPadding(context);
    final maxWidth = Responsive.getMaxWidth(context);
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      appBar: GradientAppBar(title: AppStrings.detailTitle),
      body: StarryBackground(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DetailHeaderWidget(item: item),
                  Padding(
                    padding: EdgeInsets.all(padding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CategoryBadgeWidget(category: item.category),
                        SizedBox(
                          height: isMobile
                              ? AppDimensions.spacingGiant
                              : AppDimensions.spacingXGiant,
                        ),
                        DescriptionSectionWidget(description: item.description),
                        SizedBox(
                          height: isMobile
                              ? AppDimensions.spacingGiant
                              : AppDimensions.spacingXGiant,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: InfoCardWidget(
                                icon: Icons.calendar_today_rounded,
                                label: AppStrings.date,
                                value: item.date,
                                gradient: AppColors.getDateCardGradient(),
                              ),
                            ),
                            SizedBox(
                              width: isMobile
                                  ? AppDimensions.spacingXLarge
                                  : AppDimensions.spacingXXXLarge,
                            ),
                            Expanded(
                              child: InfoCardWidget(
                                icon: Icons.tag_rounded,
                                label: AppStrings.id,
                                value: item.id,
                                gradient: AppColors.getIdCardGradient(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
