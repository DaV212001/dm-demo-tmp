import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/my_orders.dart';
import '../../models/order.dart';

class OrderDescriptionScreen extends StatefulWidget {
  final MyOrders order;

  OrderDescriptionScreen({super.key, required this.order});

  @override
  State<OrderDescriptionScreen> createState() => _OrderDescriptionScreenState();
}

class _OrderDescriptionScreenState extends State<OrderDescriptionScreen> {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> orderList = [
      {
        "title": "Name",
        "leadingIcon": Icons.category,
        "trailing": widget.order.product.name
      },
      {
        "title": "Quantity",
        "leadingIcon": Icons.balance_sharp,
        "trailing": widget.order.quantity.toString()
      },
      {
        "title": "Price",
        "leadingIcon": Icons.money,
        "trailing": "ETB${widget.order.price.toString()}"
      },
      {
        "title": "Ordered date",
        "leadingIcon": Icons.calendar_month,
        "trailing": DateFormat('yyyy-MM-dd HH:mm').format(widget.order.date!)
      },
      {
        "title": "Delivery",
        "leadingIcon": statusIcon(),
        "trailing": statusName()
      },
      {
        "title": "Destination",
        "leadingIcon": Icons.location_on,
        "trailing": widget.order.address!.country ?? ""
      },
      {"title": "", "trailing": widget.order.address!.city ?? ""},
      {"title": "", "trailing": widget.order.address!.subCity ?? ""},
      {"title": "", "trailing": widget.order.address!.woreda?? ""}
    ];
    ThemeData theme = Theme.of(context);
    return Scaffold(
        appBar: MainAppBar(
          color: theme.colorScheme.primaryContainer,
          title: "my_orders".tr(),
          hasMainIcons: false,
        ),
        body: SingleChildScrollView(
            //TODO fix the end of slider effect
            scrollDirection: Axis.vertical,
            child: Column(children: [
              Row(
                children: [
                  Expanded(
                      child: Container(
                    decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(40.r),
                            bottomRight: Radius.circular(40.r))),
                    child: Center(
                        child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        Assets.imagesLaptop,
                        fit: BoxFit.fill,
                        height: 200.h,
                        width: 200.w,
                      ),
                    )),
                  ))
                ],
              ),
              Padding(
                padding: EdgeInsets.only(top: 10.h, left: 10.w, right: 10.w),
                child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: orderList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final order = orderList[index];
                      return ListTile(
                          title: Text(order["title"],
                              style: TextStyle(fontSize: 13.sp)),
                          leading: Icon(
                            order["leadingIcon"],
                            size: 15.sp,
                          ),
                          trailing: Text(order["trailing"],
                              style: TextStyle(fontSize: 12.sp)));
                    }),
              )
            ])));
  }

  IconData statusIcon() {
    if (widget.order.status.id == Order.StatusDelivered) {
      return Icons.check_circle_outline;
    } else if (widget.order.status.id == Order.StatusShipped) {
      return Icons.delivery_dining_outlined;
    } else if (widget.order.status.id == Order.StatusProcessing) {
      return Icons.warehouse_outlined;
    } else {
      return Icons.question_mark_outlined;
    }
  }

  String statusName() {
    if (widget.order.status.id == Order.StatusDelivered) {
      return "Delivered";
    } else if (widget.order.status.id == Order.StatusShipped) {
      return "In Travel";
    } else if (widget.order.status.id == Order.StatusProcessing) {
      return "In Warehouse";
    } else {
      return "Unknown";
    }
  }
}
