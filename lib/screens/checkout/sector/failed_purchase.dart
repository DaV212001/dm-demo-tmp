import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../components/main_app_bar.dart';
class FailedPurchase extends StatefulWidget {
  const FailedPurchase({super.key});

  @override
  State<FailedPurchase> createState() => _FailedPurchaseState();
}

class _FailedPurchaseState extends State<FailedPurchase> {

  TextStyle _style = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: MainAppBar(
        title: 'failed'.tr(),
        hasSearchField: false,
        hasMainIcons: false,
        hasBackButton: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('failed'.tr(), style: _style,),
            Icon(Icons.error,color: theme.primaryColor,size: 200),
            Text('your_purchase_failed'.tr(), style: _style,)
          ],
        ),
      ),
    );
  }
}
