import 'package:flutter/material.dart';

class CircularPaymentCard extends StatefulWidget {
  final String image_url;
  final String payment_name;
  final VoidCallback press;

  CircularPaymentCard(
      {super.key,
      required this.image_url,
      required this.payment_name,
      required this.press});

  @override
  State<CircularPaymentCard> createState() => _CircularPaymentCardState();
}

class _CircularPaymentCardState extends State<CircularPaymentCard> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: widget.press,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Colors.grey,
                    image: DecorationImage(
                        image: AssetImage(widget.image_url), fit: BoxFit.fill)),
              ),
              Text(widget.payment_name)
            ]));
  }
}
