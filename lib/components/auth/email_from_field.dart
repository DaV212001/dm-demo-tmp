import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class EmailFormField extends StatelessWidget {
  final TextEditingController controller;

  const EmailFormField({
    required this.controller,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      controller: controller,
      decoration: InputDecoration(
        labelText: "email".tr(),
        border: OutlineInputBorder(),
        prefixIcon:   Icon(Icons.email),
      ),
      validator:  (value) {
        bool emailValid =
        RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}')
            .hasMatch(value!);
        if (value.isEmpty) {
          return "email_is_required".tr();
        } else if (!emailValid) {
          return "invalid_email".tr();
        }
        return null;
      },
    );
  }
}
