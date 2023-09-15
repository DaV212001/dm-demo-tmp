import 'package:flutter/material.dart';

class PhoneFormField extends StatefulWidget {
  final TextEditingController controller;

  const PhoneFormField(
      {super.key, required this.controller});

  @override
  State<PhoneFormField> createState() => _PhoneFormFieldState();
}

class _PhoneFormFieldState extends State<PhoneFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.number,
      controller: widget.controller,
      decoration: const InputDecoration(
        labelText: "Phone number",
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.phone),
      ),
      validator: (value) {
        bool phoneNumberValid =
        RegExp(r'^(?:[+0]9)?[0-9]{10}$').hasMatch(value!);
        if (value.isEmpty) {
          return "Phone number is required";
        } else if (!phoneNumberValid) {
          return "Enter a valid phone number";
        }
        return null;
      },
    );
  }
}
