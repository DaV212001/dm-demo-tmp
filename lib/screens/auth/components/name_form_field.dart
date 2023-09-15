import 'package:flutter/material.dart';

class NameFormField extends StatelessWidget {
  final TextEditingController controller;
  final String nameType;

  const NameFormField({
    required this.controller,
    required this.nameType,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextFormField(
        keyboardType: TextInputType.name,
        controller: controller,
        decoration: InputDecoration(
          labelText: "${nameType}Name",
          border: const OutlineInputBorder(),
          prefixIcon:  const Icon(Icons.person),
        ),
        validator: (value) {
          bool nameValid =
          RegExp(r'^[a-zA-Z]+$').hasMatch(value!);
          if (value.isEmpty) {
            return "${nameType}Name is required";
          } else if (!nameValid) {
            return "Enter a valid ${nameType}Name";
          }
          return null;
        },
      ),
    );
  }
}
