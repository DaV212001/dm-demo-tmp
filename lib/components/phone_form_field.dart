import 'package:easy_localization/easy_localization.dart';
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
      decoration: InputDecoration(
        labelText: "phone_number".tr(),
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.phone),
      ),
      validator: (value) {
        bool phoneNumberValid =
        RegExp(r'^(?:[+0]9)?[0-9]{10}$').hasMatch(value!);
        if (value.isEmpty) {
          return "phone_is_required".tr();
        } else if (!phoneNumberValid) {
          return "phone_invalid_error".tr();
        }
        return null;
      },
    );
  }
}
