import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/sub_subcategory.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/category/sub_subcategory_screen.dart';
import 'package:e_commerce/screens/category/subcategory_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryCard extends StatelessWidget {
  final bool isSubCategory;
  final Subcategory? subcategory;
  final SubSubcategory? subSubcategory;

  const SubcategoryCard(
      {super.key,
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
              builder: (context) => isSubCategory
                  ? SubcategoryScreen(subcategory: subcategory!)
                  : SubSubcategoryScreen(subSubcategory: subSubcategory!),
            ));
      },
      child: Container(
        padding: EdgeInsets.symmetric(
            vertical: 5, horizontal: ScreenUtils.isTablet(context) ? 15 : 7),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: AppColors.card,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
                height: ScreenUtils.isTablet(context) ? 120 : 100,
                width: double.infinity,
                child: CachedImage(
                  url: image,
                  fit: BoxFit.fill,
                )),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: ScreenUtils.isTablet(context) ? 20 : 12,
                  color: AppColors.text,
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
