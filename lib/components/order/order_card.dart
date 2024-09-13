import 'package:e_commerce/models/order.dart';
import 'package:e_commerce/models/order_info.dart';
import 'package:e_commerce/screens/order/order_description_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';

class OrderCard extends StatefulWidget {
  final OrderInfo order;

  OrderCard({
    super.key,
    required this.order,
  });

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    ThemeData theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      child: Card(
        color: theme.cardColor,
        elevation: 0,
        child: InkWell(
          onTap: () {
            PersistentNavBarNavigator.pushNewScreen(context,
                screen: OrderDescriptionScreen(order: widget.order));
          },
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  widget.order.reference,
                  style: TextStyle(
                      fontSize: isTablet ? 12.sp : 14.sp,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5.h),
                Text(
                  "ETB ${widget.order.amount}",
                  style: TextStyle(
                      fontSize: isTablet ? 10.sp : 12.sp,
                      color: theme.colorScheme.primary),
                ),
                SizedBox(height: 5.h),
                Text(
                  "${widget.order.time} ${tr('ago')}",
                  style: TextStyle(fontSize: 12.sp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget status(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    ThemeData theme = Theme.of(context);
    if (widget.order.items?[0].orderStatusId ==
        Order.StatusDelivered.toString()) {
      return Container(
        padding: EdgeInsets.all(5),
        child: Text("Delivered",
            style: TextStyle(
                color: theme.colorScheme.tertiary,
                fontSize: isTablet ? 10.sp : 12.sp)),
        decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(5.r)),
      );
    } else if (widget.order.items?[0].orderStatusId ==
        Order.StatusShipped.toString()) {
      return Container(
        padding: EdgeInsets.all(5),
        child: Text("In Travel",
            style: TextStyle(
                color: theme.colorScheme.tertiary,
                fontSize: isTablet ? 10.sp : 12.sp)),
        decoration: BoxDecoration(
            color: theme.cardColor, borderRadius: BorderRadius.circular(5.r)),
      );
    } else if (widget.order.items?[0].orderStatusId ==
        Order.StatusProcessing.toString()) {
      return Container(
        padding: EdgeInsets.all(5),
        child: Text("In Warehouse",
            style: TextStyle(
                color: theme.colorScheme.tertiary,
                fontSize: isTablet ? 10.sp : 12.sp)),
        decoration: BoxDecoration(
            color: theme.cardColor, borderRadius: BorderRadius.circular(5.r)),
      );
    } else {
      return Container(
        padding: EdgeInsets.all(5),
        child: Text("Unknown",
            style: TextStyle(
                color: theme.colorScheme.tertiary,
                fontSize: isTablet ? 10.sp : 12.sp)),
        decoration: BoxDecoration(
            color: theme.cardColor, borderRadius: BorderRadius.circular(5.r)),
      );
    }
  }
}
