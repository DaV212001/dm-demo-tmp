
import 'package:e_commerce/screens/cart/payment_field_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'component/circular_payment_card.dart';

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
      "image_url": ""
    },
      {
        "payment_name": "Hello Cash",
        "image_url": ""
      },
      {
        "payment_name": "Ebirr-coop",
        "image_url": ""
      },

  ];
  final List<Map<String, dynamic>> cash = [
    {
      "payment_name": "Cash",
      "image_url": ""
    }
    ];

  final List<Map<String, dynamic>> loan = [
    {
      "payment_name": "Neged Bank",
      "image_url": ""
    },
    {
      "payment_name": "Awash Bank",
      "image_url": ""
    },

    {
      "payment_name": "Dashen Bank",
      "image_url": ""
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
        title: Text('payment_mode'.tr(), style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17.0),
        child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              Text("mobile_banking".tr(),style: _style,),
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
                                        payment_instruction: "",
                                      )));
                            },
                          ),
                      ),
                    SizedBox(width: 10)
                  ],
                ),
              Text("cash".tr(), style: _style,),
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
                                    payment_instruction: "",
                                  )));
                        },
                      ),
                  SizedBox(width: 10)
                ],
              ),
              Text("loan".tr(), style: _style,),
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
                                      payment_instruction: "",
                                    )));
                          },
                        ),
                     ),
                  SizedBox(width: 10)
                ],
              ),
            ],
          ),
      )
    );
  }
}
