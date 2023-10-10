import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ValidateAccountCard extends StatefulWidget {
  final String label;
  final VoidCallback onPress;

  const ValidateAccountCard(
      {super.key, required this.label, required this.onPress});

  @override
  State<ValidateAccountCard> createState() => _ValidateAccountCardState();
}

class _ValidateAccountCardState extends State<ValidateAccountCard> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: theme.colorScheme.primaryContainer,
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
                          style: TextStyle(
                              color: theme.colorScheme.primary, fontSize: 12))),
                  MaterialButton(
                      onPressed: widget.onPress,
                      color: theme.colorScheme.primary,
                      height: 30,
                      child: Text('validate'.tr(),
                          style:
                              TextStyle(color: theme.cardColor, fontSize: 12)))
                ],
              ))
            ],
          ),
        ));
  }
}
