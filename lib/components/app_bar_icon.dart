import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppBarIcon extends StatelessWidget {
  final Icon icon;
  final int number;
  const AppBarIcon({super.key, required this.icon, required this.number});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Stack(
        children: [
          IconButton(
              onPressed: () {},
              icon:icon
          ),
          Visibility(
            visible: number != 0,
            child: Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                ),
                child: Text(
                  number.toString(),
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


