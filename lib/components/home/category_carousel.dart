import 'package:e_commerce/components/subcategory_card.dart';

import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class CategoryCarousel extends StatefulWidget {
  final Category category;

  const CategoryCarousel({super.key, required this.category});

  @override
  State<CategoryCarousel> createState() => _CategoryCarouselState();
}

class _CategoryCarouselState extends State<CategoryCarousel> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Header(title: widget.category.name),
        SizedBox(
          height: ScreenUtils.isTablet(context) ? 200 : 150,
          width: double.infinity,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.category.subcategories.length,
            itemExtent: ScreenUtils.isTablet(context) ? 210 : 165,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  child: SubcategoryCard(
                    isSubCategory: true,
                    subcategory: widget.category.subcategories[index]
                  ));
            },
          ),
        )
      ],
    );
  }
}
