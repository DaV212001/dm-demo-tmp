import 'package:e_commerce/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  final TextEditingController controller;
  final String name;
  final bool required;

  const CustomFormField({
    required this.controller,
    required this.name,
    this.required = true,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.name,
      controller: controller,
      decoration: InputDecoration(
        labelText: name,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
            const BorderSide(width: 1, color: AppColors.primary)
        ),
      ),
      validator: (value) {
        if (value!.isEmpty && required) {
          return "is_required".tr(args: [name]);
        }
        return null;
      },
    );
  }
}
