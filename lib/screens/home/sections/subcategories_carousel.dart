import 'package:e_commerce/components/subcategory_circular_card.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryCarousel extends StatelessWidget {
  final List<Subcategory> subcategories;
  const SubcategoryCarousel({
    super.key, required this.subcategories,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Header(title: "Categories",showMore: true,),
        SizedBox(
          width: double.infinity,
          height: ScreenUtils.isTablet(context) ? 275 : 185,
          child: GridView.builder(
            scrollDirection: Axis.horizontal,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: 0.85,
                crossAxisCount: 2, // Number of rows
                crossAxisSpacing: 0,
                mainAxisSpacing: 0),
            itemCount: subcategories.length,
            itemBuilder: (context, index) {
              return SubcategoryCircularCard(
                subcategory: subcategories[index]
              );
            },
          ),
        ),
      ],
    );
  }
}
