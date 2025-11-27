import 'package:flutter/material.dart';
import '../viewmodel/main_viewmodel.dart';
import '../model/item.dart';
import '../../../core/widgets/gradient_app_bar.dart';
import '../../../core/widgets/starry_background.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive.dart';
import 'widgets/item_card_widget.dart';
import 'detail/detail_screen.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final MainViewModel _viewModel = MainViewModel();

  @override
  Widget build(BuildContext context) {
    final items = _viewModel.getItems();
    final padding = Responsive.getPadding(context);
    final maxWidth = Responsive.getMaxWidth(context);

    return Scaffold(
      appBar: GradientAppBar(title: AppStrings.appTitle),
      body: StarryBackground(
        child: items.isEmpty
            ? _buildEmptyState(context)
            : Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: ListView.builder(
                    padding: EdgeInsets.all(padding),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return ItemCardWidget(
                        item: items[index],
                        onTap: () => _navigateToDetail(context, items[index]),
                      );
                    },
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: Responsive.getFontSize(context, 60, 80, 100),
            color: AppColors.white.withAlpha(128),
          ),
          const SizedBox(height: 16),
          Text(
            'No items available',
            style: TextStyle(
              fontSize: Responsive.getFontSize(context, 16, 18, 20),
              color: AppColors.white.withAlpha(128),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToDetail(BuildContext context, Item item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(item: item),
      ),
    );
  }
}
