import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  const Button({super.key, required this.text, required this.press});

  final String text;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Material(
        elevation: 5,
        borderRadius: BorderRadius.circular(5),
        color: theme.buttonTheme.colorScheme?.primary,
        child: MaterialButton(
          minWidth: 250,
          padding: const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
          onPressed: press, // add this here
          child: Text(text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 17).copyWith(
                  color: theme.buttonTheme.colorScheme?.secondary,
                  fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
