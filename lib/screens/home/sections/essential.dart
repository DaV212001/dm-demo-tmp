import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Essential extends StatelessWidget {
  final List<Item> items;

  const Essential({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 165.w : 200.w;
    final double desiredItemHeight = isTablet ? 230.h : 260.h;
    final double childAspectRatio = desiredItemHeight / desiredItemWidth;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        children: [
          Header(title: "essential".tr()),
          SizedBox(
            width: double.infinity,
            height: desiredItemHeight * 2,
            child: GridView.builder(
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio:  childAspectRatio,// increasing will make it thinner while decreasing will make it wider
                  crossAxisCount: 2,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return ItemCard(item: items[index]);
                }),
          ),
        ],
      ),
    );
  }
}
