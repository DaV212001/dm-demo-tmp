import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SuccessfulPurchase extends StatefulWidget {
  const SuccessfulPurchase({super.key});

  @override
  State<SuccessfulPurchase> createState() => _SuccessfulPurchaseState();
}

class _SuccessfulPurchaseState extends State<SuccessfulPurchase> {
  Timer? timer;

  @override
  void initState() {
    super.initState();

    // Start a timer to navigate to the next screen after 5 seconds.
    timer = Timer(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/main');
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  TextStyle _style = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'success'.tr(),
              style: _style,
            ),
            Icon(Icons.check_circle,
                color: Theme.of(context).colorScheme.secondaryContainer,
                size: 200),
            Text(
              'your_purchase_was_successful'.tr(),
              style: _style,
            )
          ],
        ),
      ),
    );
  }
}
