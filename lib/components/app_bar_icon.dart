import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppBarIcon extends StatelessWidget {
  final Icon icon;
  final int number;
  final Function() onPress;

  const AppBarIcon(
      {super.key,
      required this.icon,
      required this.number,
      required this.onPress});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(onPressed: onPress, icon: icon),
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
                    fontSize: 13),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
