import 'package:easy_localization/easy_localization.dart';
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
          labelText: "name".tr(args: [nameType]),
          border: const OutlineInputBorder(),
          prefixIcon:  const Icon(Icons.person),
        ),
        validator: (value) {
          bool nameValid =
          RegExp(r'^[a-zA-Z]+$').hasMatch(value!);
          if (value.isEmpty) {
            return "name_is_required".tr(args: [nameType]);
          } else if (!nameValid) {
            return "enter_a_valid".tr()+ "name".tr(args: [nameType]);
          }
          return null;
        },
      ),
    );
  }
}
