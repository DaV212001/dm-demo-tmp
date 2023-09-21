import 'dart:async';

import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../models/cart.dart';


class AppBarCartIcon extends StatefulWidget {

 const AppBarCartIcon({super.key});

  @override
  State<AppBarCartIcon> createState() => _AppBarCartIconState();
}

class _AppBarCartIconState extends State<AppBarCartIcon> {
    void getcount1(){
    setState(() {
      Cart.updateItemCount();
    });
    Timer(Duration(milliseconds: 1), () {
      getcount2();
    });
  }
  void getcount2(){
    setState(() {
      Cart.updateItemCount();
    });
    Timer(Duration(milliseconds: 1), () {
      getcount1();
    });
  }
  @override
  void initState(){
    getcount1();
    setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(right: 10),
        child: Stack(
            children: [
            IconButton(
            onPressed: () {},
        icon: const Icon(
          Icons.shopping_cart_outlined,
          color: Colors.black,
          size: 40,
        )),
        Positioned(
        top: 0,
        right: 0,
        child: Container(
        padding: const EdgeInsets.all(5),
        decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary,
        ),
        child: Text(
          Cart.num.toString(),
        style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 13
        ),
        ),
        ),
        ),
        ],
        ),
        );
  }
}

