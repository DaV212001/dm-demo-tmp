import 'dart:async';

import 'package:e_commerce/screens/cart/section/payemnt_mode.dart';
import 'package:flutter/material.dart';

import '../../../models/cart.dart';
import '../../../utils/app_colors.dart';
import '../section/order_page.dart';
class TotalAndCheckout extends StatefulWidget {
  String label;
  final VoidCallback press;
  TotalAndCheckout({super.key, required this.label, required this.press});

  @override
  State<TotalAndCheckout> createState() => _TotalAndCheckoutState();
}

class _TotalAndCheckoutState extends State<TotalAndCheckout> {
  var num = 0;
  late Timer timer;

  void getCartItemCounts() {//Later find a better way
    timer = Timer.periodic(const Duration(milliseconds: 1), (timer) {
      if (!mounted) {
        timer.cancel(); // Stop the timer if the widget is not mounted
        return;
      }
      setState(() {
        Cart.updateItemCount();
        num = Cart.num;
      });
    });
  }
  @override
  void initState() {
    super.initState();
    getCartItemCounts();
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.transparent,
      child: Container(
        decoration: const BoxDecoration(
            color: AppColors.lightPrimary,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))
        ),
        height: 80,
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total: ${Cart.getTotalPrice.toString()}',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  onPressed: widget.press,
                  child: Text(widget.label),
                ),
              ],
            )
        ),
      ),
    );
  }
}
