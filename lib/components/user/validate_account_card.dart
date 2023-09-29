import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class ValidateAccountCard extends StatefulWidget {
  final String label;
  final VoidCallback onPress;

  const ValidateAccountCard({super.key, required this.label, required this.onPress});

  @override
  State<ValidateAccountCard> createState() => _ValidateAccountCardState();
}

class _ValidateAccountCardState extends State<ValidateAccountCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: AppColors.validation,
        ),
        height: 45,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Expanded(
                  child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: Text("validate_your".tr(args: [widget.label]),
                          style: const TextStyle(
                              color: AppColors.primary, fontSize: 12))),
                  MaterialButton(
                      onPressed: widget.onPress,
                      color: AppColors.primary,
                      height: 30,
                      child: Text('validate'.tr(),
                          style:
                              TextStyle(color: AppColors.card, fontSize: 12)))
                ],
              ))
            ],
          ),
        ));
  }
}
