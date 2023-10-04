import 'package:e_commerce/components/category/subcategory_circular_card.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryScreen extends StatefulWidget {
  final Subcategory subcategory;

  const SubcategoryScreen({super.key, required this.subcategory});

  @override
  State<SubcategoryScreen> createState() => _SubcategoryScreenState();
}

class _SubcategoryScreenState extends State<SubcategoryScreen> {
  @override
  Widget build(BuildContext context) {
    const double desiredItemWidth = 150;
    const double desiredItemHeight = 150;
    final double screenWidth = ScreenUtils.width(context);

    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    const double childAspectRatio = desiredItemWidth / desiredItemHeight;

    return Scaffold(
      appBar: MainAppBar(
        title: widget.subcategory.name,
        hasSearchField: false,
      ),
      body: GridView.builder(
          itemCount: widget.subcategory.subSubcategories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
            mainAxisSpacing: ScreenUtils.isTablet(context) ? 3 : 0,
          ),
          itemBuilder: (context, j) {
            return SubcategoryCircularCard(
                isSubCategory: false,
                subSubcategory: widget.subcategory.subSubcategories[j]);
          }),
    );
  }
}
