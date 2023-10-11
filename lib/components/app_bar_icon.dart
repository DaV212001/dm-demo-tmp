import 'package:e_commerce/components/svg_icon.dart';
import 'package:flutter/material.dart';

class AppBarIcon extends StatelessWidget {
  final SvgIcon icon;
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
        Padding(
            padding: EdgeInsets.symmetric(vertical: 3),
            child: IconButton(onPressed: onPress, icon: icon)),
        Visibility(
          visible: number != 0,
          child: Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.buttonTheme.colorScheme?.primary
              ),
              child: Text(
                number.toString(),
                style: TextStyle(
                    color: theme.buttonTheme.colorScheme?.secondary,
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
