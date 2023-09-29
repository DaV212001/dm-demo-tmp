import 'package:e_commerce/components/checkout/circular_payment_card.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/checkout/payment_field_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PaymentMethodScreen extends StatefulWidget {
  final List<Map<String, dynamic>> payment_type;
  final String payment_name;
  PaymentMethodScreen({super.key, required this.payment_type, required this.payment_name});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  final TextStyle _style = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        title: "payment_method".tr(),
        hasMainIcons: false,
        hasSearchField: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.payment_name,style: _style,),
          const SizedBox(height:15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var index in widget.payment_type)
                CircularPaymentCard(
                  payment_name: index["payment_name"],
                  image_url: index["image_url"],
                  press: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PaymentFieldScreen(
                                payment_mode: index["payment_name"],
                                payment_instruction: index["payment_instruction"]
                            )));
                  },
                )
            ],
          )
        ],
      ),
    );
  }
}
