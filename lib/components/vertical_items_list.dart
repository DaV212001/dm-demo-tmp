import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class VerticalItemsList extends StatelessWidget {
  final List<Item> items;
  const VerticalItemsList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final double desiredItemWidth = ScreenUtils.isTablet(context) ? 250 : 150;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 300 : 200;
    final double screenWidth = ScreenUtils.width(context);

    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        mainAxisSpacing: ScreenUtils.isTablet(context) ? 5 : 0,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ItemCard(item: items[index]);
      },
    );
  }
}
