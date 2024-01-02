import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhoneFormField extends StatefulWidget {
  final TextEditingController controller;

  const PhoneFormField({super.key, required this.controller});

  @override
  State<PhoneFormField> createState() => _PhoneFormFieldState();
}

class _PhoneFormFieldState extends State<PhoneFormField> {
  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return TextFormField(
      keyboardType: TextInputType.number,
      controller: widget.controller,
      style: isTablet ? AppTheme.inputFieldStyleTablet : null,
      decoration: InputDecoration(
        labelText: "phone_number".tr(),
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.phone, size: isTablet ? 15.sp : null),
        prefixIconConstraints: isTablet ? AppTheme.inputFieldIconTablet : null,
        errorStyle: isTablet ? AppTheme.inputFieldErrorStyleTablet : null,
        suffixIconConstraints: isTablet ? AppTheme.inputFieldIconTablet : null,
        prefixText: '+251 '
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
