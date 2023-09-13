import 'package:flutter/material.dart';
class PasswordFormField extends StatefulWidget {
  var controller;
  var label;
  PasswordFormField({super.key, this.controller, this.label});

  @override
  State<PasswordFormField> createState() => _PasswordFormFieldState();
}

class _PasswordFormFieldState extends State<PasswordFormField> {
  @override
  Widget build(BuildContext context) {
    bool passwordToggle = false;

    return TextFormField(
        keyboardType: TextInputType.text,
        obscureText: passwordToggle,
        controller: widget.controller,
        decoration: InputDecoration(
            labelText: widget.label,
            border: const OutlineInputBorder(),
            prefixIcon: const Icon(Icons.lock),
            suffixIcon: InkWell(
              child:IconButton(
                icon: Icon( passwordToggle==true? Icons.visibility:Icons.visibility_off),
                onPressed: () {
                  setState(() {
                    passwordToggle = !passwordToggle;
                  });
                },
              )
              // Icon( passwordToggle==true? Icons.visibility:Icons.visibility_off),
              // onTap: () {
              //  setState(() {
              //    passwordToggle = !passwordToggle;
              //  });
              // },
            )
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
