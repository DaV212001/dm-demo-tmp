import 'package:flutter/material.dart';

class PasswordFormField extends StatelessWidget {
  final TextEditingController controller;

  const PasswordFormField({
    required this.controller,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool passwordToggle = true;

    return TextFormField(
      keyboardType: TextInputType.text,
      obscureText: passwordToggle,
      controller: controller,
      decoration: InputDecoration(
          labelText: "Password",
          border: const OutlineInputBorder(),
          prefixIcon: const Icon(Icons.lock),
          suffixIcon: InkWell(
            onTap: () {
              passwordToggle = !passwordToggle;
            },
            child: Icon(
                passwordToggle ? Icons.visibility : Icons.visibility_off),
          )
      ),
        validator:  (value) {
          bool phone_number_valid =
          RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(value!);
          if (value.isEmpty) {
            return "Password is required";
          }
          else if (controller.text.length < 8) {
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
