import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/category/subcategory_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubcategoryCircularCard extends StatelessWidget {
  final Subcategory subcategory;

  const SubcategoryCircularCard({
    super.key,
    required this.subcategory,
  });

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final ThemeData theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SubcategoryScreen(subcategory: subcategory),
            ));
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 1.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: isTablet? 35.r : 40.r,
              backgroundColor: theme.cardColor,
              child: ClipOval(
                child: CachedImage(
                  url: subcategory.image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 5.h),
            FittedBox(
                child: Text(
                  subcategory.name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: isTablet ? 11.sp : 14.sp,
                      color: theme.colorScheme.secondaryContainer),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
