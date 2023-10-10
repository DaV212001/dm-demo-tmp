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
    final ThemeData theme = Theme.of(context);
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
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.primaryColor
              ),
              child: Text(
                number.toString(),
                style: TextStyle(
                    color: theme.cardColor,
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
