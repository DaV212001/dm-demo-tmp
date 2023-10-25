import 'package:e_commerce/components/checkout/cart_item_list.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../services/order_service.dart';

class StepperTwo extends StatefulWidget {
  final Address? addressSelected;
  StepperTwo({super.key, this.addressSelected});

  @override
  State<StepperTwo> createState() => _StepperTwoState();
}

class _StepperTwoState extends State<StepperTwo> {

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    TextStyle styleTitle = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.bold,
    );
    TextStyle styleOther = TextStyle(
        fontSize: 13, fontWeight: FontWeight.w500, color: theme.unselectedWidgetColor);
    TextStyle styleOtherBolder =
    TextStyle(fontSize: 13, fontWeight: FontWeight.bold);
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
        ),
        MaterialButton(
    onPressed: () async{
      print("Send order");
      OrderService service = OrderService();
      print(Cart.orderItemVariations);
      var response = await service.sendOrder(
        Cart.orderItemVariations
      );
      print(response.statusCode);
    },child: Text("Send"))
      ],
    );
  }

  Widget customDivider() {
    return Column(
      children: [
        SizedBox(height: 20),
        Divider(
          color: Theme.of(context).colorScheme.secondaryContainer,
          height: 2,
          thickness: 1,
        ),
        SizedBox(height: 20),
      ],
    );
  }

}
