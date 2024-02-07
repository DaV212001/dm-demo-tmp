import 'package:e_commerce/components/category/subcategory_circular_card.dart';
import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class SubcategorySection extends StatelessWidget {
  final List<Subcategory> subcategories;

  const SubcategorySection({super.key, required this.subcategories});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 115.w : 200.w;
    final double desiredItemHeight = isTablet ? 120.h : 125.h;
    final double screenWidth = ScreenUtils.width(context);
    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        children: [
          Header(title: "top_brands".tr()),
          SizedBox(
            width: double.infinity,
            height: desiredItemHeight * 2,
            child: GridView.builder(
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: childAspectRatio,
                    // increasing will make it thinner while decreasing will make it wider
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: isTablet ? 10.w : 25.w,
                    crossAxisSpacing: isTablet ? 10.h : 5.h),
                itemCount: subcategories.length,
                itemBuilder: (context, index) {
                  return SubcategoryCircularCard(subcategory: subcategories[index]);
                }),
          ),
        ],
      ),
    );
  }
}
