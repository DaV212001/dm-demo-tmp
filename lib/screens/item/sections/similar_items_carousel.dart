import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SimilarItemsCarousel extends StatelessWidget {
  final List<Item> items;
  const SimilarItemsCarousel({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final double desiredItemWidth = ScreenUtils.isTablet(context) ? 275 : 220;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 300 : 250;
    return Column(
      children: [
        Header(title: "similar_products".tr()),
        SizedBox(
          height:desiredItemHeight,
          width: double.infinity,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemExtent: desiredItemWidth,
            itemBuilder: (BuildContext context, int index) {
              return ItemCard(
                item: items[index],
              );
            },
          ),
        )
      ],
    );
  }
}
