import 'package:e_commerce/components/checkout/cart_item_list.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/utils/cart.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../models/payment.dart';

class OrderSummaryStep extends StatefulWidget {
  final Address? addressSelected;
  final Payment? paymentSelected;

  OrderSummaryStep({super.key, this.addressSelected, this.paymentSelected});

  @override
  State<OrderSummaryStep> createState() => _OrderSummaryStepState();
}

class _OrderSummaryStepState extends State<OrderSummaryStep> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    TextStyle styleTitle = TextStyle(
      fontSize: 15.sp,
      fontWeight: FontWeight.bold,
    );
    TextStyle styleOther = TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
        color: theme.unselectedWidgetColor);
    TextStyle styleOtherBolder =
        TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'delivery'.tr(),
          style: styleTitle,
        ),
        SizedBox(height: 5.h),
        Text(
          '${widget.addressSelected?.region}, ${widget.addressSelected?.city}, ${widget.addressSelected?.country}',
          style: styleOther,
        ),
        Text(
          'payment_method'.tr(),
          style: styleTitle,
        ),
        SizedBox(height: 5.h),
        Text(
          widget.paymentSelected!.name,
          style: styleOther,
        ),
        customDivider(),
        Text(
          'order_list'.tr(),
          style: styleTitle,
        ),
        for (var item in Cart.cartItems)
          CheckoutCartItems(
            item_name: item.name,
            item_quantity: item.quantity.toString(),
            item_price: item.price.toString(),
          ),
        customDivider(),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('shipping_fee'.tr(), style: styleOtherBolder),
          Text('etb'.tr(), style: styleOtherBolder)
          // TODO await for the api and integrate the Loading indicator
        ]),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'order_total'.tr(),
              style: styleOtherBolder,
            ),
            Text('etb'.tr(args: [Cart.getTotalPrice.toString()]),
                style: styleOtherBolder)
          ],
        ),
        customDivider(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'total'.tr(),
              style: styleOtherBolder,
            ),
            Text('etb'.tr(args: [Cart.getTotalPrice.toString()]),
                style: styleOtherBolder),
          ],
        ),
        SizedBox(height: 10.h)
      ],
    );
  }

  Widget customDivider() {
    return Column(
      children: [
        SizedBox(height: 20.h),
        Divider(
          color: Theme.of(context).colorScheme.secondaryContainer,
          height: 2,
          thickness: 1,
        ),
        SizedBox(height: 20.h),
      ],
    );
  }
}
