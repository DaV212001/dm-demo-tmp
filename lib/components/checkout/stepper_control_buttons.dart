import 'package:e_commerce/components/button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StepperControlButtons extends StatelessWidget {
  final int index;
  final Function() next;
  final Function()? back;

  const StepperControlButtons(
      {super.key, required this.next, this.back, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (index != 0) Button(width: 175, press: back!, text: 'back'.tr()),
        Spacer(),
        Button(width: 175, press: next, text: nextButtonText())
      ],
    );
  }

  String nextButtonText(){
    if(index == 0) {
      return 'continue'.tr();
    } else{
      return 'confirm'.tr();
    }
  }
}
