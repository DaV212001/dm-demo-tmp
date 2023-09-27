import 'package:e_commerce/screens/auth/validation_screen.dart';
import 'package:e_commerce/screens/user/components/validate_account_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ValidationAlertList extends StatelessWidget {
  const ValidationAlertList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ValidateAccountCard(
          label: "email".tr(),
          onPress: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ValidationScreen(label: "email".tr()),
              ),
            );
          },
        ),
        const SizedBox(height: 10),
        ValidateAccountCard(
          label: "phone_number".tr(),
          onPress: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    ValidationScreen(label: "phone_number".tr()),
              ),
            );
          },
        ),
      ],
    );
  }
}
