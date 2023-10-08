import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/checkout/circular_payment_card.dart';
import 'package:e_commerce/components/phone_form_field.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/checkout/payment_field_screen.dart';
import 'package:e_commerce/screens/checkout/payment_mode_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StepperThree extends StatefulWidget {
  final Function(int) activePhase;
  StepperThree({super.key, required this.activePhase});

  @override
  State<StepperThree> createState() => _StepperThreeState();
}

class _StepperThreeState extends State<StepperThree> {
  String payment_name = '';
  String payment_instruction = '';
  bool sele = true;
  void customOnStepBack() {
    widget.activePhase(1);
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
            replacement: PaymentFieldScreen(
              payment_instruction: payment_instruction,
              payment_mode: payment_name,
              selectedScreen: (value){
                setState(() {
                  sele = true;
                  customOnStepBack();
                });
              },
            ),
            visible: sele,
            child: PaymentModeScreen(
              paymentName: (name){
                setState(() {
                  payment_name = name;
                });
              },
              paymentInstructions: (paymentInstruction){
                setState(() {
                  payment_instruction = paymentInstruction;
                });
              },
              selectedScreen: (value){
                setState(() {
                  sele = false;
                });
              },
            ))
      ],
    );
  }

  Widget customDivider() {
    return const Column(
      children: [
        SizedBox(height: 5),
        Divider(
          color: AppColors.grey,
          height: 2,
          thickness: 1,
        ),
        SizedBox(height: 5),
      ],
    );
  }
}
