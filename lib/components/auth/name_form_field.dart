import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
    final bool isTablet = ScreenUtils.isTablet(context);
    return Expanded(
      child: TextFormField(
        keyboardType: TextInputType.name,
        controller: controller,
        style:
            isTablet ? AppTheme.inputFieldStyleTablet : null,
        decoration: InputDecoration(
          labelText: "name".tr(args: [nameType]),
          border: const OutlineInputBorder(),
          prefixIcon: Icon(Icons.person, size: isTablet ? 15.sp : null),
          prefixIconConstraints:
              isTablet ? AppTheme.inputFieldIconTablet : null,
          errorStyle: isTablet ? AppTheme.inputFieldErrorStyleTablet : null,
        ),
        validator: (value) {
          bool nameValid = RegExp(r'^[a-zA-Z]+$').hasMatch(value!);
          if (value.isEmpty) {
            return "name_is_required".tr(args: [nameType]);
          } else if (!nameValid) {
            return "enter_a_valid".tr() + "name".tr(args: [nameType]);
          }
          return null;
        },
      ),
    );
  }
}
