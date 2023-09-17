import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/screens/home/components/category_carousel.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class ThreeCategories extends StatelessWidget {
  final List<Category> categories;
  const ThreeCategories({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: categories.length,
        itemExtent: ScreenUtils.isTablet(context) ? 280 : 200,
        itemBuilder: (BuildContext context, int index) {
          return CategoryCarousel(category: categories[index]);
        }
    );
  }
}
