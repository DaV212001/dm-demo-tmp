import 'package:e_commerce/screens/cart/section/payment_field.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../component/circular_payment_card.dart';

class PaymentMode extends StatefulWidget {
  const PaymentMode({super.key});

  @override
  State<PaymentMode> createState() => _PaymentModeState();
}

class _PaymentModeState extends State<PaymentMode> {
  final TextStyle _style = const TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.bold,
  );
  final ScrollController _scrollController = ScrollController();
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
    }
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          color: AppColors.primary,
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Payment mode', style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              Text("Mobile Banking",style: _style,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    for (var index in mobileBanking)
                      Expanded(
                        child: CircularPaymentCard(
                            payment_name: index['payment_name'],
                            image_url: index['image_url'],
                            press: (){
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => PaymentField(
                                        payment_mode: index['payment_name'],
                                        payment_instruction: index['payment_instruction'],
                                      )));
                            },
                          ),
                      ),
                  ],
                ),
              customDivider(),
              Text("Cash", style: _style,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  for (var index in cash)
                    CircularPaymentCard(
                        payment_name: index['payment_name'],
                        image_url: index['image_url'],
                        press: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PaymentField(
                                    payment_mode: index['payment_name'],
                                    payment_instruction: index['payment_instruction'],
                                  )));
                        },
                      ),
                  SizedBox(width: 10)
                ],
              ),
              customDivider(),
              Text("Loan", style: _style,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  for (var index in loan)
                     Expanded(
                       child: CircularPaymentCard(
                          payment_name: index['payment_name'],
                          image_url: index['image_url'],
                          press: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => PaymentField(
                                      payment_mode: index['payment_name'],
                                      payment_instruction: index['payment_instruction'],
                                    )));
                          },
                        ),
                     ),
                ],
              ),
            ],
          ),
      )
    );
  }
  Widget customDivider(){
    return const Column(
      children: [
        SizedBox(height: 5),
        Divider(
            height: 2,
            thickness: 2
        ),
        SizedBox(height: 5),
      ],
    );
  }
}
