import 'package:flutter/material.dart';

class EmailFormField2 extends StatelessWidget {
  final TextEditingController controller;

  const EmailFormField2({
    required this.controller,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      controller: controller,
      decoration: const InputDecoration(
        labelText: "Email",
        border: OutlineInputBorder(),
        prefixIcon:   Icon(Icons.email),
      ),
      validator:  (value) {
        bool emailValid =
        RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}')
            .hasMatch(value!);
        if (value.isEmpty) {
          return "Email is required";
        } else if (!emailValid) {
          return "Email invalid";
        }
        return null;
      },
    );
  }
}
