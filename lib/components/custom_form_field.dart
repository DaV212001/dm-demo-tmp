import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  final TextEditingController controller;
  final String name;
  final bool required;
  final int maxLines;
  final int minLines;
  final String? hint;

  const CustomFormField({
    required this.controller,
    required this.name,
    this.required = true,
    this.maxLines = 1,
    this.minLines = 1,
    this.hint,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      minLines: minLines,
      keyboardType: TextInputType.name,
      controller: controller,
      textAlignVertical: TextAlignVertical.top,
      decoration: InputDecoration(
        hintText: hint,
        labelText: name,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
            BorderSide(width: 1, color: Theme
                .of(context)
                .colorScheme
                .primary)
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
