import 'package:e_commerce/components/checkout/cart_item_list.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StepperTwo extends StatefulWidget {
  Address? addressSelected;
  StepperTwo({super.key, this.addressSelected});

  @override
  State<StepperTwo> createState() => _StepperTwoState();
}

class _StepperTwoState extends State<StepperTwo> {
  String payment_name = '';
  String payment_instruction = '';
  bool sele = true;
  List tabs = [];
  final phoneNumberController = TextEditingController();

  TextStyle styleTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );
  TextStyle styleOther = TextStyle(
      fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.greyDarker);
  TextStyle styleOtherBolder =
  TextStyle(fontSize: 13, fontWeight: FontWeight.bold);
  bool isAddressSelected = false;
  int activePhase = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'delivery'.tr(),
          style: styleTitle,
        ),
        SizedBox(height: 5),
        Text(
          '${widget.addressSelected?.woreda}, ${widget.addressSelected?.subCity}, ${widget.addressSelected?.city}, ${widget.addressSelected?.country}',
          style: styleOther,
        ),
        customDivider(),
        Text(
          'order_list'.tr(),
          style: styleTitle,
        ),
        for (var item in Cart.items)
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
    SizedBox(height: 10),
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
        )
      ],
    );
  }

  Widget customDivider() {
    return const Column(
      children: [
        SizedBox(height: 20),
        Divider(
          color: AppColors.grey,
          height: 2,
          thickness: 1,
        ),
        SizedBox(height: 20),
      ],
    );
  }

}
