import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CodeFormField extends StatelessWidget {
  final TextEditingController controller;

  const CodeFormField({
    required this.controller,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return TextFormField(
        keyboardType: TextInputType.emailAddress,
        //Later change this to number only
        controller: controller,
        style: isTablet ? AppTheme.inputFieldStyleTablet : null,
        decoration: InputDecoration(
          labelText: "code".tr(),
          border: OutlineInputBorder(),
          prefixIcon: Icon(Icons.numbers, size: isTablet ? 15.sp : null),
          prefixIconConstraints:
              isTablet ? AppTheme.inputFieldIconTablet : null,
          suffixIconConstraints:
              isTablet ? AppTheme.inputFieldIconTablet : null,
          errorStyle: isTablet ? AppTheme.inputFieldErrorStyleTablet : null,
        ),
        validator: (value) {
          if (value!.isEmpty) {
            return "code_is_required".tr();
          }
          return null;
        });
  }
}
