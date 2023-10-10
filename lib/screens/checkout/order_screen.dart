import 'package:e_commerce/components/bottom_cost_bar.dart';
import 'package:e_commerce/components/checkout/addresses_radio_button.dart';
import 'package:e_commerce/components/checkout/cart_item_list.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/screens/address/add_edit_address_screen.dart';
import 'package:e_commerce/screens/checkout/payment_mode_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  bool isAddressSelected = false;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    TextStyle styleTitle = TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.bold,
    );
    TextStyle styleOther =
        TextStyle(color: theme.colorScheme.primary, fontSize: 14);
    return Scaffold(
      appBar: MainAppBar(
        title: 'checkout'.tr(),
        hasMainIcons: false,
        hasSearchField: false,
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 17),
          child: ListView(
            children: [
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
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('shipping_fee'.tr(), style: styleTitle),
                CircularProgressIndicator(strokeAlign: 0.4)
                // await for the api and integrate the Loading indicator
              ]),
              customDivider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('order_total'.tr()),
                  Text('etb'.tr(args: [Cart.getTotalPrice.toString()]),
                      style: styleOther)
                ],
              ),
              SizedBox(height: 30),
              shipping(theme),
              customDivider(),
              RadioAddressButton(onAddressSelected: (value) {
                setState(() {
                  print(value);
                  isAddressSelected = value;
                });
              })
            ],
          )),
      bottomNavigationBar: BottomCostBar(
        buttonLabel: "continue".tr(),
        deliveryText: "delivery_charges".tr(),
        cost: Cart.getTotalPrice.toString(),
        onClick: () {
          if (isAddressSelected) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const PaymentModeScreen()));
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('please_select_an_address'.tr())),
            );
          }
        },
      ),
    );
  }

  Widget customDivider() {
    return const Column(
      children: [
        SizedBox(height: 5),
        Divider(
          color: Colors.black,
          height: 2,
          thickness: 1,
        ),
        SizedBox(height: 5),
      ],
    );
  }

  Widget shipping(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'shipping_billing'.tr(),
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextButton(
            child: Text("add_address".tr(),
                style:
                    TextStyle(color: theme.colorScheme.primary, fontSize: 14)),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AddEditAddressScreen()));
            })
      ],
    );
  }
}
