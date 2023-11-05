import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDropdownFormField extends StatelessWidget {
  final String? value;
  final List<String> items;
  final String labelText;
  final void Function(String?) onChanged;

  const CustomDropdownFormField({
    super.key,
    required this.value,
    required this.items,
    required this.labelText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return DropdownButtonFormField2<String>(
      isExpanded: true,
      decoration: InputDecoration(
        labelText: labelText,
        contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 5.h : 16.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        focusColor: theme.colorScheme.primary,
        suffixIconConstraints: isTablet ? AppTheme.inputFieldIconTablet : null,
        errorStyle: isTablet ? AppTheme.inputFieldErrorStyleTablet : null,
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(width: 1, color: theme.colorScheme.primary)),
      ),
      hint: Text("select_your".tr(args: [labelText]),
          style: isTablet ? AppTheme.inputFieldStyleTablet : null
      ),
      style: isTablet ? AppTheme.inputFieldStyleTablet : null,
      items: items
          .map((item) =>
          DropdownMenuItem<String>(
            value: item,
            child: Text(
              item,
              style: isTablet ? AppTheme.inputFieldStyleTablet : null,
            ),
          ))
          .toList(),
      validator: (value) {
        if (value == null) {
          return "please_select".tr(args: [labelText]);
        }
        return null;
      },
      onChanged: onChanged,
      onSaved: (value) {
        value = value.toString();
      },
      value: value,
      buttonStyleData: ButtonStyleData(
        padding: EdgeInsets.only(right: 8.w),
      ),
      iconStyleData: IconStyleData(
        icon: Icon(
          Icons.arrow_drop_down,
          color: Colors.black45,
        ),
        iconSize: 24.sp,
      ),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          color:  theme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
      menuItemStyleData: MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
      ),
    );
  }
}
