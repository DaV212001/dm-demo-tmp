import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/home/category_card.dart';
import '../../../models/category.dart';
import '../../../utils/screen_utils.dart';

class CategoriesScreen extends StatelessWidget {
  final List<Category> categories;
  const CategoriesScreen({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 165.w : 200.w;
    final double desiredItemHeight = isTablet ? 230.h : 260.h;
    final double childAspectRatio = desiredItemHeight / desiredItemWidth;
    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 12,right: 12),
      child: GridView.builder(
        physics: NeverScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio:  childAspectRatio,// increasing will make it thinner while decreasing will make it wider
              crossAxisCount: 2,
              mainAxisSpacing: isTablet ? 15.h : 10.h,
              crossAxisSpacing: isTablet ? 15.w : 10.w
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return CategoryCard(category: categories[index]);
          }),
    );
  }
}
