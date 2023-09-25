import 'package:flutter/material.dart';

import '../section/payment_field.dart';
import 'circular_payment_card.dart';
class PaymentMethods extends StatefulWidget {
  List<Map<String, dynamic>> payment_type;
  String payment_name;
  PaymentMethods({super.key, required this.payment_type, required this.payment_name});

  @override
  State<PaymentMethods> createState() => _PaymentMethodsState();
}

class _PaymentMethodsState extends State<PaymentMethods> {
  final TextStyle _style = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold
  );
  @override
  Widget build(BuildContext context) {
    return Column(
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
                          builder: (context) => PaymentField(
                              payment_mode: index["payment_name"],
                              payment_instruction: index["payment_instruction"]
                          )));
                },
              )
          ],
        )
      ],
    );
  }
}
