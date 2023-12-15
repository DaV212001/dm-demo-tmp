import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VariationCard extends StatelessWidget {
  final ItemVariation variation;
  final ItemType itemType;
  final bool isSelected;

  const VariationCard(
      {super.key,
      required this.variation,
      required this.isSelected,
      required this.itemType});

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
            color: isSelected
                ? AppTheme.gold
                : theme.unselectedWidgetColor,
          ),
          color: theme.scaffoldBackgroundColor,
        ),
        child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: variation.measurements.length,
            itemBuilder: (context, index) {
              return Text(
                itemType.variationFields[index] +
                    ": " +
                    variation.measurements[index].toString(),
                style: TextStyle(
                    color: isSelected
                        ? theme.colorScheme.tertiary
                        : theme.unselectedWidgetColor,
                    fontSize: ScreenUtils.isTablet(context) ? 13.spMax : 15.spMax),
              );
            }));
  }
}
