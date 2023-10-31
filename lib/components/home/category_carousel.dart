import 'package:e_commerce/components/subcategory_card.dart';

import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryCarousel extends StatefulWidget {
  final Category category;

  const CategoryCarousel({super.key, required this.category});

  @override
  State<CategoryCarousel> createState() => _CategoryCarouselState();
}

class _CategoryCarouselState extends State<CategoryCarousel> {
  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Column(
      children: [
        Header(title: widget.category.name),
        SizedBox(
          height:isTablet? 180.h : 160.h,
          width: double.infinity,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.category.subcategories.length,
            itemExtent: isTablet? 150.w : 180.w,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                  margin: EdgeInsets.symmetric(horizontal: 5.w),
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
