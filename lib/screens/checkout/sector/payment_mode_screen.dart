import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../components/checkout/circular_payment_card.dart';

class PaymentModeScreen extends StatefulWidget {
  late Function(String)? paymentName;
  late Function(String)? paymentInstructions;
  late Function(bool)? selectedScreen;
  PaymentModeScreen({super.key, this.paymentName, this.paymentInstructions,this.selectedScreen});

  @override
  State<PaymentModeScreen> createState() => _PaymentModeScreenState();
}

class _PaymentModeScreenState extends State<PaymentModeScreen> {
  final List<Map<String, dynamic>> mobileBanking = [
    {
      "payment_name": "SahayPay",
      "image_url": "",
      "payment_instruction": "- SahayPay instruction one\n\n"
                              "- SahayPay instruction two\n\n"
                               "- SahayPay instruction three"
    },
      {
        "payment_name": "Hello Cash",
        "image_url": "",
      "payment_instruction": "- Hello Cash instruction one\n\n"
                              "- Hello Cash instruction two\n\n"
                                "- Hello Cash instruction three"
      },
      {
        "payment_name": "Ebirr-coop",
        "image_url": "",
        "payment_instruction":"- Ebirr-coop instruction one\n\n"
                                "- Ebirr-coop instruction two\n\n"
                                  "- Ebirr-coop instruction three"
      },

  ];
  final List<Map<String, dynamic>> cash = [
    {
      "payment_name": "Cash",
      "image_url": "",
      "payment_instruction":"- Cash instruction one\n\n"
                              "- Cash instruction two\n\n"
                                "- Cash instruction three"
    },
    ];

  final List<Map<String, dynamic>> loan = [
    {
      "payment_name": "Neged Bank",
      "image_url": "",
      "payment_instruction": "- Neged Bank instruction one\n\n"
                              "- Neged Bank instruction two\n\n"
                                 "- Neged Bank instruction three"
    },
    {
      "payment_name": "Awash Bank",
      "image_url": "",
      "payment_instruction":"- Awash Bank instruction one\n\n"
                             "- Awash Bank instruction two\n\n"
                              "- Awash Bank instruction three"
    },

    {
      "payment_name": "Dashen Bank",
      "image_url": "",
      "payment_instruction":"- Dashen Bank instruction one\n\n"
                             "- Dashen Bank instruction two\n\n"
                              "- Dashen Bank instruction three"
    }
    ];

  TextStyle _style = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );
  @override
  Widget build(BuildContext context) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
      Text("loan".tr(),style: _style,),
          SizedBox(height: 5),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (var method in loan)
            CircularPaymentCard(
              payment_name: method["payment_name"],
              image_url: method["image_url"],
              press: () {
                setState(() {
                  widget.selectedScreen!(false);
                  widget.paymentName!(method["payment_name"]);
                  widget.paymentInstructions!(method["payment_instruction"]);
                });
              },
            )
        ],
      ),
          customDivider(),
      Text('mobile_banking'.tr(), style: _style,),
      SizedBox(height: 5),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (var method in mobileBanking)
            CircularPaymentCard(
              payment_name: method["payment_name"],
              image_url: method["image_url"],
              press: () {
                setState(() {
                  widget.selectedScreen!(false);
                  widget.paymentName!(method["payment_name"]);
                  widget.paymentInstructions!(method["payment_instruction"]);
                });

              },
            )
        ],
      ),
          customDivider(),
    ]);
  }
  Widget customDivider(){
    return const Column(
      children: [
        SizedBox(height: 15),
        Divider(
            height: 2,
            thickness: 2
        ),
        SizedBox(height: 15),
      ],
    );
  }
}
