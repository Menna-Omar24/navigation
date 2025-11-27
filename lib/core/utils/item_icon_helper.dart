import 'package:flutter/material.dart';
import '../../features/items/model/item.dart';

class ItemIconHelper {
  static IconData getIconForItem(Item item) {
    final title = item.title.toLowerCase();
    if (title.contains('design') || title.contains('ui') || title.contains('ux')) {
      return Icons.palette_rounded;
    } else if (title.contains('flutter') || title.contains('development') || title.contains('app')) {
      return Icons.code_rounded;
    } else if (title.contains('responsive') || title.contains('layout')) {
      return Icons.devices_rounded;
    } else if (title.contains('color') || title.contains('theory')) {
      return Icons.color_lens_rounded;
    } else if (title.contains('navigation')) {
      return Icons.navigation_rounded;
    } else {
      return Icons.star_rounded;
    }
  }
}




