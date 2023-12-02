import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SimilarItemsCarousel extends StatelessWidget {
  final List<Item> items;
  const SimilarItemsCarousel({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 150.w : 200.w;
    final double desiredItemHeight = isTablet ? 260.h : 250.h;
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
