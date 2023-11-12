import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/order.dart';
import 'package:e_commerce/screens/order/order_description_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:moment_dart/moment_dart.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../models/my_orders.dart';

class OrderCard extends StatefulWidget {
  final MyOrders order;

  OrderCard({
    super.key,
    required this.order,
  });

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  // var date = DateFormat('yyyy-MM-dd HH:mm').format(widget.order.date!);
  // Moment moment = Moment.parse('2023-10-02T13:54:48.000000Z');
  // print(moment);
  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    ThemeData theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isTablet ? 10.w : 30.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            child: Text(
              '${widget.order.createdAt.format('MMMM')} ${widget.order.createdAt.day}-${widget.order.createdAt.year}'
                  ' ${widget.order.createdAt.format('HH:mm')}'??"",
              style: TextStyle(fontSize: 12.sp),
            ),
          ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                child: Text(
                  "${widget.order.timeDifference} ${tr('ago')}"??"",
                  style: TextStyle(fontSize: 12.sp),
                ),
              ),
          Card(
            elevation: 3,
            child: InkWell(
              onTap: () {
                pushNewScreen(context,
                    screen: OrderDescriptionScreen(order: widget.order));
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            widget.order.product.name!,
                            style: TextStyle(
                                fontSize: isTablet ? 12.sp : 14.sp,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "ETB${widget.order.price}",
                            style: TextStyle(
                                fontSize: isTablet ? 10.sp : 12.sp,
                                color: theme.colorScheme.primary),
                          ),
                          SizedBox(height: 10.h),
                          status(context)
                        ],
                      )),
                      Center(
                        child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.r)),
                            child: SizedBox(
                              height: isTablet ? 80.h : 100.h,
                              width: isTablet ? 85.w : 110.w,
                              child: CachedImage(
                                url: widget.order.product.image!,
                                fit: BoxFit.fill,
                              ),
                            )),
                      )
                    ]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget status(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    ThemeData theme = Theme.of(context);
    if (widget.order.orderStatusId == Order.StatusDelivered.toString()) {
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
    } else if (widget.order.orderStatusId == Order.StatusShipped.toString()) {
      return Container(
        padding: EdgeInsets.all(5),
        child: Text("In Travel",
            style: TextStyle(
                color: theme.colorScheme.tertiary,
                fontSize: isTablet ? 10.sp : 12.sp)),
        decoration: BoxDecoration(
            color: theme.cardColor, borderRadius: BorderRadius.circular(5.r)),
      );
    } else if (widget.order.orderStatusId == Order.StatusProcessing.toString()) {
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
