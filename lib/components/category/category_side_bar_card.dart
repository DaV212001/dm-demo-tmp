import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategorySideBarCard extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategorySideBarCard(
      {super.key,
      required this.category,
      required this.onTap,
      required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: theme.colorScheme.secondaryContainer,
        child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
          SizedBox(
            height: 80.h,
            child: CachedImage(
              url: category.image,
              fit: BoxFit.fill,
            ),
          ),
          FittedBox(
            child: Text(
              category.name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.sp
              ),
            ),
          ),
          Divider(
            height: 2.h,
            color: isSelected
                ? theme.primaryColor
                : theme.colorScheme.inversePrimary,
            thickness: 2.h,
          )
        ]),
      ),
    );
  }
}
