import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/checkout/cart_item_list.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/order_info.dart';
import 'package:e_commerce/screens/verify_paymnet/verify_payment_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';

class OrderDescriptionScreen extends StatefulWidget {
  final OrderInfo order;

  OrderDescriptionScreen({super.key, required this.order});

  @override
  State<OrderDescriptionScreen> createState() => _OrderDescriptionScreenState();
}

class _OrderDescriptionScreenState extends State<OrderDescriptionScreen> {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> orderList = [
      {
        "title": "Price",
        "leadingIcon": Icons.money,
        "trailing": "ETB ${widget.order.amount.toString()}"
      },
      {
        "title": "Ordered date",
        "leadingIcon": Icons.calendar_month,
        "trailing":
            '${widget.order.createdAt?.format('MMMM')} ${widget.order.createdAt?.day}-${widget.order.createdAt?.year}'
                ' ${widget.order.createdAt?.format('HH:mm')}'
      },
      {"title": "", "trailing": "${widget.order.time} ${tr('ago')}"},
      {
        "title": "Destination",
        "leadingIcon": Icons.location_on,
        "trailing":
            widget.order.items != null && widget.order.items![0].address != null
                ? widget.order.items![0].address.toString()
                : "Unknown"
      },
    ];
    return Scaffold(
        appBar: MainAppBar(
          title: "my_orders".tr(),
          hasMainIcons: false,
        ),
        body: SingleChildScrollView(
            //TODO fix the end of slider effect
            scrollDirection: Axis.vertical,
            child: Padding(
              padding: EdgeInsets.all(10.sp),
              child: Column(children: [
                Text(
                  widget.order.reference,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: orderList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final order = orderList[index];
                      return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              order["leadingIcon"],
                              size: 35.sp,
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Text(order["title"],
                                style: TextStyle(fontSize: 13.sp)),
                            Spacer(),
                            Text(order["trailing"],
                                maxLines: 3,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                ))
                          ]);
                    }),
                customDivider(),
                Text(
                  'order_list'.tr(),
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (widget.order.items != null)
                  for (var item in widget.order.items!)
                    CheckoutCartItems(
                      item_name: item.product?.name.toString() ?? "null",
                      item_quantity: item.quantity.toString(),
                      item_price: ((double.tryParse(item.discountPrice) ??
                                  double.tryParse(item.price) ??
                                  0) *
                              (double.tryParse(item.quantity) ?? 1))
                          .toString(),
                    ),
                customDivider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'order_total'.tr() + " " + "without_delivery".tr(),
                      style: TextStyle(
                          fontSize: 13.sp, fontWeight: FontWeight.bold),
                    ),
                    Text('etb'.tr(args: [widget.order.amount.toString()]),
                        style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold))
                  ],
                ),
                SizedBox(
                  height: 30.h,
                ),
                Button(
                    text: "verify_payment".tr(),
                    press: () {
                      PersistentNavBarNavigator.pushNewScreen(context,
                          screen: VerifyPaymentScreen(
                              referenceNumber: widget.order.reference,
                              popTimes: 3));
                    })
              ]),
            )));
  }

  Widget customDivider() {
    return Column(
      children: [
        SizedBox(height: 15.h),
        Divider(
          color: Theme.of(context).colorScheme.secondaryContainer,
          height: 2,
          thickness: 1,
        ),
        SizedBox(height: 15.h),
      ],
    );
  }
}
