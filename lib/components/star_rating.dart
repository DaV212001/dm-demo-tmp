import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StarRating extends StatelessWidget {
  final double rating;

  const StarRating({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final ThemeData theme = Theme.of(context);
    final roundedRating = rating.round();
    return Row(
      children: List.generate(5, (index) {
        return Container(
          margin: EdgeInsets.only(right: 2.w),
          child: Icon(
            Icons.star,
            color: index < roundedRating
                ? theme.canvasColor
                : theme.unselectedWidgetColor,
            size: isTablet ? 11.sp : 15.sp,
          ),
        );
      }),
    );
  }
}
