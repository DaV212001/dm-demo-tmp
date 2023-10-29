import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/sub_subcategory.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/category/sub_subcategory_screen.dart';
import 'package:e_commerce/screens/category/subcategory_screen.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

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
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return GestureDetector(
      onTap: () {
        pushNewScreen(
          context,
          screen: isSubCategory
              ? SubcategoryScreen(subcategory: subcategory!)
              : SubSubcategoryScreen(subSubcategory: subSubcategory!),
          withNavBar: false,
          pageTransitionAnimation: PageTransitionAnimation.cupertino,
        );
      },
      child: Container(
        margin: EdgeInsets.all(3.w),
        padding: EdgeInsets.only(left: 5.w, right: 5.w, bottom: 5.h),
        decoration: BoxDecoration(
          borderRadius: AppTheme.allBorderRadius,
          color: theme.cardColor,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
                height: isTablet ? 100.h : 100.h,
                width: double.infinity,
                child: CachedImage(
                  url: image,
                  fit: BoxFit.contain,
                )),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: isTablet ? 11.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.tertiary
              ),
            ),
          ],
        ),
      ),
    );
  }
}
