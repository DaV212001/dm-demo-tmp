import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SuccessfulOrderStep extends StatefulWidget {
  const SuccessfulOrderStep({super.key});

  @override
  State<SuccessfulOrderStep> createState() => _SuccessfulOrderStepState();
}

class _SuccessfulOrderStepState extends State<SuccessfulOrderStep> {
  TextStyle _style = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 130.h),
          Text(
            'success'.tr(),
            style: _style,
          ),
          Icon(Icons.check_circle,
              color: Theme.of(context).colorScheme.secondaryContainer,
              size: 200),
          Text(
            'Your order has been created', //Todo localization
            style: _style,
          ),
          SizedBox(
            height: 15.h,
          ),
          Text(
            'This order will expire if payment is not processed with in 24 hours',
            //Todo localization
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 15.h,
          ),
          Text(
            'You can process payment now or latter in your profile page\'s my orders page.',
            //Todo localization
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 130.h),
        ],
      ),
    );
  }
}
