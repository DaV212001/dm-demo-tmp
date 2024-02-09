import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmailOrPhoneNumberFormField extends StatelessWidget {
  final TextEditingController controller;

  const EmailOrPhoneNumberFormField({
    required this.controller,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      controller: controller,
      style: isTablet ? AppTheme.inputFieldStyleTablet : null,
      decoration: InputDecoration(
        labelText: "email_or_phone".tr(),
        border: OutlineInputBorder(),
        prefixIcon: Icon(
          Icons.email,
          size: isTablet ? 15.sp : null,
        ),
        prefixIconConstraints: isTablet ? AppTheme.inputFieldIconTablet : null,
        suffixIconConstraints: isTablet ? AppTheme.inputFieldIconTablet : null,
        errorStyle: isTablet ? AppTheme.inputFieldErrorStyleTablet : null,
      ),
      validator: (value) {
        print(value);
        bool phone_number_valid =
        RegExp(r'^(?:09\d{8}|251\d{9})$').hasMatch(value!);
        bool emailValid =
            RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}').hasMatch(value);
        print(phone_number_valid);
        if (value.isEmpty) {
          return "email_is_required".tr();
        } else if (!emailValid && !phone_number_valid) {
          return "invalid".tr();
        }
        return null;
      },
    );
  }
}
