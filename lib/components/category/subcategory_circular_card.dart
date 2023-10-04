import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/sub_subcategory.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/category/sub_subcategory_screen.dart';
import 'package:e_commerce/screens/category/subcategory_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryCircularCard extends StatelessWidget {
  final bool isSubCategory;
  final Subcategory? subcategory;
  final SubSubcategory? subSubcategory;

  const SubcategoryCircularCard({super.key,
    this.subcategory,
    required this.isSubCategory,
    this.subSubcategory});

  @override
  Widget build(BuildContext context) {
    String title;
    String image;
    if (isSubCategory) {
      title = subcategory!.name;
      image = subcategory!.image;
    } else {
      title = subSubcategory!.name;
      image = subSubcategory!.image;
    }
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
              isSubCategory
                  ? SubcategoryScreen(subcategory: subcategory!)
                  : SubSubcategoryScreen(subSubcategory: subSubcategory!),
            ));
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
              radius: ScreenUtils.isTablet(context) ? 45 : 30,
              backgroundColor: AppColors.card,
              child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: CachedImage(
                    url: image,
                    fit: BoxFit.contain,
                  ))),
          const SizedBox(height: 5),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: ScreenUtils.isTablet(context) ? 15 : 11,
                color: AppColors.grey),
          )
        ],
      ),
    );
  }
}
