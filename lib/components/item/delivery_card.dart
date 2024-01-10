import 'package:e_commerce/models/delivery.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryCard extends StatelessWidget {
  final Delivery delivery;
  final bool isSelected;

  const DeliveryCard(
      {super.key, required this.delivery, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
        margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(10.r)),
          border: Border.all(
            width: 1.0,
            color: isSelected ? AppTheme.gold : theme.unselectedWidgetColor,
          ),
          color: theme.scaffoldBackgroundColor,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            delivery.deliveryType.name,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? theme.colorScheme.tertiary
                    : theme.unselectedWidgetColor,
                fontSize: ScreenUtils.isTablet(context) ? 13.spMax : 15.spMax),
          ),
          Text(
            "initial_price"
                .tr(args: [delivery.deliveryType.initialPrice.toString()]),
            style: TextStyle(
                color: isSelected
                    ? theme.colorScheme.tertiary
                    : theme.unselectedWidgetColor,
                fontSize: ScreenUtils.isTablet(context) ? 11.spMax : 13.spMax),
          ),
          Text(
            "per_weight"
                .tr(args: [delivery.deliveryType.weightPrice.toString()]),
            style: TextStyle(
                color: isSelected
                    ? theme.colorScheme.tertiary
                    : theme.unselectedWidgetColor,
                fontSize: ScreenUtils.isTablet(context) ? 11.spMax : 13.spMax),
          ),
          Text(
            "per_distance"
                .tr(args: [delivery.deliveryType.distancePrice.toString()]),
            style: TextStyle(
                color: isSelected
                    ? theme.colorScheme.tertiary
                    : theme.unselectedWidgetColor,
                fontSize: ScreenUtils.isTablet(context) ? 11.spMax : 13.spMax),
          )
        ]));
  }
}
