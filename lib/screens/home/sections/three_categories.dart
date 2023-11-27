import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/components/home/category_carousel.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class ThreeCategories extends StatelessWidget {
  final List<Category> categories;
  const ThreeCategories({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {

    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: categories.length,
        itemExtent: ScreenUtils.isTablet(context) ? 220.h : 200.h,
        itemBuilder: (BuildContext context, int index) {
          return CategoryCarousel(category: categories[index]);
        }
    );
  }
}
