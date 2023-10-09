import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class BestDeals extends StatelessWidget {
  final List<Item> items;

  const BestDeals({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final double desiredItemWidth = ScreenUtils.isTablet(context) ? 240 : 215;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 220 : 250;
    final double childAspectRatio = desiredItemHeight / desiredItemWidth;
    final double mainAxisSpacing = ScreenUtils.isTablet(context) ? 5 : 0;

    return Column(
      children: [
        Header(title: "best_deals".tr()),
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
