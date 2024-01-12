import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/category/subcategory_screen.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class SubcategoryCard extends StatelessWidget {
  final Subcategory? subCategory;

  const SubcategoryCard(
      {super.key,
      this.subCategory});

  @override
  Widget build(BuildContext context) {

    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return GestureDetector(
      onTap: () {
        pushNewScreen(
          context,
          screen: SubcategoryScreen(subcategory: subCategory!),
          withNavBar: false,
          pageTransitionAnimation: PageTransitionAnimation.cupertino,
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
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
                  url: subCategory!.image,
                  fit: BoxFit.contain,
                )),
            Text(
              subCategory!.name,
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
