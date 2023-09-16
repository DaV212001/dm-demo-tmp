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
    return Column(
      children: [
        const Header(title: "Best Deals",showMore: true,),
        GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.9 ,
              crossAxisCount: ScreenUtils.isTablet(context) ? 3 : 2,
              mainAxisSpacing: ScreenUtils.isTablet(context) ? 5 : 0,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return ItemCard(item: items[index], hasButton: false);
            }),
      ],
    );
  }
}
