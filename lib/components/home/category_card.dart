import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/components/star_rating.dart';
import 'package:e_commerce/screens/item/item_screen.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../models/category.dart';
import '../../screens/home/sections/sub_categories.dart';

class CategoryCard extends StatefulWidget {
  final Category category;

  const CategoryCard({
    super.key,
    required this.category,
  });

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final ThemeData theme = Theme.of(context);
    return Flexible(
      child: Material(
        color: theme.cardColor,
        borderRadius: AppTheme.allBorderRadius,
        child: InkWell(
          onTap: (){
            print(widget.category.subcategories);
            pushNewScreen(
              context,
              screen: SubCategories(categoryName: widget.category.name,subCategories: widget.category.subcategories),
              withNavBar: false,
              pageTransitionAnimation: PageTransitionAnimation.cupertino,
            );
          },
          splashColor: theme.colorScheme.secondaryContainer,
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
            SizedBox(
              height: 80.h,
              child: CachedImage(
                url: widget.category.image,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(height: 7,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7.0),
              child: FittedBox(
                child: Text(
                  widget.category.name,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontSize: isTablet ? 10.sp : 14.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.tertiary),
                ),
              ),
            )
          ]),
        ),
      ),
    );
  }

  Widget buildDetails(BuildContext context, ThemeData theme) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Expanded(
      child: Container(
        padding: EdgeInsets.only(bottom: 5.h, left: 5.w, right: 5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              widget.category.name,
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontSize: isTablet ? 10.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.tertiary),
            ),

          ],
        ),
      ),
    );
  }
}
