import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/components/star_rating.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewCard extends StatelessWidget {
  final Review review;

  const ReviewCard({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ClipOval(
                child: CircleAvatar(
                  backgroundColor: theme.cardColor,
                  radius: isTablet ? 16.sp : 18.sp,
                  child: CachedImage(
                  url: review.user.profilePicture != null
                      ? review.user.profilePicture!
                      : "",
                  fit: BoxFit.cover,
                ),
                ),
              ),
              SizedBox(
                width: 5.w,
              ),
              Text(
                "${review.user.firstName} ${review.user.lastName}",
                style: TextStyle(
                    color: theme.colorScheme.secondaryContainer,
                    fontSize: isTablet ? 13.sp : 15.sp),
              ),
              SizedBox(
                width: 10.w,
              ),
              Text(
                review.rating.toString(),
                style: TextStyle(fontSize: isTablet ? 13.sp : 15.sp),
              ),
              StarRating(rating: review.rating.toDouble()),
            ],
          ),
          // SizedBox(
          //   height: 7.h,
          // ),
          // Text(
          //   '${review.createdAt!.format('MMMM')} ${review.createdAt!.day}-${review.createdAt!.year} '
          //       '${review.createdAt!.format('HH:mm')}' ?? "",
          //   style: TextStyle(
          //       color: theme.colorScheme.secondaryContainer,
          //       fontSize: isTablet ? 11.sp : 13.sp),
          // ),
          // Text(
          //   "${review.timeDifference!} ${tr('ago')}"??"",
          //   style: TextStyle(
          //       color: theme.colorScheme.secondaryContainer,
          // fontSize: isTablet ? 11.sp : 13.sp),
          // ),
          SizedBox(
            height: 7.h,
          ),
          Text(
            review.title,
            style: TextStyle(
                fontSize: isTablet ? 15.sp : 17.sp,
                fontWeight: FontWeight.w500),
          ),
          SizedBox(
            height: 7.h,
          ),
          Text(
            review.body,
            style: TextStyle(
                fontSize: isTablet ? 13.sp : 15.sp,
                fontWeight: FontWeight.w300),
          )
        ],
      ),
    );
  }
}
