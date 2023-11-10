import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/checkout/sector/payment_methods.dart';
import 'package:flutter/material.dart';

class PaymentStep extends StatefulWidget {
  final Address? addressSelected;

  // final Function next;
  // final Function back;

  PaymentStep({super.key, this.addressSelected});

  @override
  State<PaymentStep> createState() => _PaymentStepState();
}

class _PaymentStepState extends State<PaymentStep> {
  final List<Map<String, dynamic>> methods = [
    {
      "payment_name": "Chapa",
      "image_url": Assets.paymentsChapa,
      "payment_instruction":
          "Pay using Chapa and you will have finalized your payment. After you finish payment just close the tab and you will be able to find the order in my orders screen",
      "url": "http://checkout.chapa.co/checkout/web/payment/PL-ueFSJ9MF623g"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PaymentMethods(
          methods: methods,
        )
      ],
    );
  }

  Widget customDivider() {
    return Column(
      children: [
        SizedBox(height: 5),
        Divider(
          color: Theme.of(context).colorScheme.secondaryContainer,
          height: 2,
          thickness: 1,
        ),
        SizedBox(height: 5),
      ],
    );
  }
}
