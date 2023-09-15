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
    bool passwordToggle = false;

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
          bool phone_number_valid =
          RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(value!);
          if (value.isEmpty) {
            return "Password is required";
          }
          else if (widget.controller.text.length < 8) {
            return "Password length should not be less than 8";
          }
          else if (!phone_number_valid) {
            return "Enter a valid password composed of small letter(a-z) capital letter(A-Z) numbers(0-9) "
                "and symbols like(!@#\$&*~)";
          }
          return null;
        }

    );
  }
}
