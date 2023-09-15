import 'package:flutter/material.dart';

class EmailOrPhoneNumberFormField extends StatelessWidget {
  final TextEditingController controller;

  const EmailOrPhoneNumberFormField({
    required this.controller,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      controller: controller,
      decoration: const InputDecoration(
        labelText: "Email or Phone number",
        border: OutlineInputBorder(),
        prefixIcon:   Icon(Icons.email),
      ),
      validator:  (value) {
        bool phone_number_valid =
        RegExp(r'^(?:[+0]9)?[0-9]{10}$').hasMatch(value!);
        bool emailValid =
        RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}')
            .hasMatch(value!);
        if (value.isEmpty) {
          return "Email is required";
        } else if (!emailValid && !phone_number_valid) {
          return "Invalid";
        }
        return null;
      },
    );
  }
}
