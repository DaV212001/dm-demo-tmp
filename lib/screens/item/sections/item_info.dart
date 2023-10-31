import 'package:e_commerce/components/star_rating.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemInfo extends StatelessWidget {
  final String title;
  final String? description;
  final double rating;
  final int noOfRating;

  const ItemInfo(
      {super.key,
      required this.title,
      required this.description,
      required this.rating,
      required this.noOfRating});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final ThemeData theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.only(bottom: 10.h, top: 10.h),
      padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 20.w : 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                color: theme.colorScheme.tertiary,
                fontWeight: FontWeight.w600,
                fontSize: isTablet ? 15.sp : 17.sp),
          ),
          description != null ? Text(
            description!,
            style: TextStyle(
                color: theme.colorScheme.tertiary,
                fontSize: isTablet ? 13.sp : 15.sp),
          ) : SizedBox.shrink(),
          Row(
            children: [
              StarRating(rating: rating),
              SizedBox(
                width: 10.w,
              ),
              Text(
                noOfRating.toString(),
                style: TextStyle(
                    color: theme.colorScheme.secondaryContainer,
                    fontSize: isTablet ? 13.sp : 15.sp),
              ),
            ],
          )
        ],
      ),
    );
  }
}
