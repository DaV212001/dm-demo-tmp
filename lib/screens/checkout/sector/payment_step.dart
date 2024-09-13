import 'package:e_commerce/components/checkout/circular_payment_card.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/checkout/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';

class PaymentStep extends StatefulWidget {
  final String url;
  final Address? addressSelected;

  PaymentStep({super.key, this.addressSelected, required this.url});

  @override
  State<PaymentStep> createState() => _PaymentStepState();
}

class _PaymentStepState extends State<PaymentStep> {
  late List<Map<String, dynamic>> methods;

  @override
  void initState() {
    methods = [
      {
        "payment_name": "Chapa",
        "image_url": Assets.paymentsChapa,
        "payment_instruction":
            "Pay using Chapa and you will have finalized your payment. After you finish payment just close the tab and you will be able to find the order in my orders screen",
        "url": widget.url
      }
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    TextStyle _style = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.bold,
    );
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
        "payment_methods",
        style: _style,
      ),
      SizedBox(height: 5),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (var method in methods)
            CircularPaymentCard(
              payment_name: method["payment_name"],
              image_url: method["image_url"],
              press: () {
                PersistentNavBarNavigator.pushNewScreenWithRouteSettings(
                  context,
                  settings: RouteSettings(name: '/payment'),
                  screen: PaymentScreen(url: method["url"]),
                  withNavBar: false,
                  pageTransitionAnimation: PageTransitionAnimation.cupertino,
                );
              },
            )
        ],
      ),
      customDivider(),
    ]);
  }

  Widget customDivider() {
    return const Column(
      children: [
        SizedBox(height: 15),
        Divider(height: 2, thickness: 2),
        SizedBox(height: 15),
      ],
    );
  }
}
