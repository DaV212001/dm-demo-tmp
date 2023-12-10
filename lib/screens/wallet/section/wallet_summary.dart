import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../models/payment.dart';

class WalletSummaryStep extends StatefulWidget {
  final String amount;
  final Payment? paymentSelected;

  WalletSummaryStep({super.key, required this.amount, this.paymentSelected});

  @override
  State<WalletSummaryStep> createState() => _WalletSummaryStepState();
}

class _WalletSummaryStepState extends State<WalletSummaryStep> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    TextStyle styleTitle = TextStyle(
      fontSize: 15.sp,
      fontWeight: FontWeight.bold,
    );
    TextStyle styleOther = TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
        color: theme.unselectedWidgetColor);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'amount'.tr(),
              style: styleTitle,
            ),
            Text('etb'.tr(args: [widget.amount]),
                style: styleOther),
          ],
        ),
        customDivider(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'payment_method'.tr(),
              style: styleTitle,
            ),
            Text(widget.paymentSelected!.name,
                style: styleOther),
          ],
        )
      ],
    );
  }

  Widget customDivider() {
    return Column(
      children: [
        SizedBox(height: 10.h),
        Divider(
          color: Theme.of(context).colorScheme.secondaryContainer,
          height: 2,
          thickness: 1,
        ),
        SizedBox(height: 10.h),
      ],
    );
  }
}
