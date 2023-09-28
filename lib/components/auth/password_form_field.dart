import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
class PasswordFormField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  const PasswordFormField({super.key, required this.controller, required this.label});

  @override
  State<PasswordFormField> createState() => _PasswordFormFieldState();
}

class _PasswordFormFieldState extends State<PasswordFormField> {
  Icon icon = Icon(Icons.visibility);
  bool obscure = true;
  @override
  Widget build(BuildContext context) {

    return TextFormField(
        keyboardType: TextInputType.text,
        obscureText: obscure,
        controller: widget.controller,
        decoration: InputDecoration(
            labelText: widget.label,
            border: const OutlineInputBorder(),
            prefixIcon: const Icon(Icons.lock),
          suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  if (obscure == true) {
                    obscure = false;
                    icon = Icon(Icons.visibility_off);
                  } else {
                    obscure = true;
                    icon = Icon(Icons.visibility);
                  }
                });
              },
              icon: icon
          ),
        ),
        validator:  (value) {
          if (value!.isEmpty) {
            return "password_is_required".tr();
          } else if (widget.controller.text.length < 8) {
            return "password_length_error".tr();
          } else if (!RegExp(r'(?=.*?[A-Z])').hasMatch(value)) {
            return "password_capital_error".tr();
          } else if (!RegExp(r'(?=.*?[a-z])').hasMatch(value)) {
            return "password_small_error".tr();
          } else if (!RegExp(r'(?=.*?[0-9])').hasMatch(value)) {
            return "password_number_error".tr();
          } else if (!RegExp(r'(?=.*?[!@#\\$&*~])').hasMatch(value)) {
            return "password_symbol_error".tr();
          }
          return null;
        }

    );
  }
}
