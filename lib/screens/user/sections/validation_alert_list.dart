import 'package:e_commerce/screens/auth/validation_screen.dart';
import 'package:e_commerce/screens/user/components/validate_account_card.dart';
import 'package:flutter/material.dart';

class ValidationAlertList extends StatelessWidget {
  const ValidationAlertList({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        ValidateAccountCard(
          label: "Email",
          onPress: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ValidationScreen(label: "Email"),
              ),
            );
          },
        ),
        const SizedBox(height: 10),
        ValidateAccountCard(
          label: "Phone number",
          onPress: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ValidationScreen(label: "Phone number"),
              ),
            );
          },
        ),
      ],
    );
  }
}
