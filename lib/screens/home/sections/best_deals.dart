import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class BestDeals extends StatelessWidget {
  final List<Item> items;

  const BestDeals({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final double desiredItemWidth = ScreenUtils.isTablet(context) ? 275 : 220;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 300 : 235;
    final double childAspectRatio = desiredItemHeight / desiredItemWidth;
    final double mainAxisSpacing = ScreenUtils.isTablet(context) ? 5 : 0;

    return Column(
      children: [
        const Header(
          title: "Best Deals",
        ),
        SizedBox(
          width: double.infinity,
          height: desiredItemHeight * 2 + mainAxisSpacing * 4,
          child: GridView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio:  childAspectRatio,// increasing will make it thinner while decreasing will make it wider
                crossAxisCount: 2,
                mainAxisSpacing: mainAxisSpacing,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ItemCard(item: items[index]);
              }),
        ),
      ],
    );
  }
}
