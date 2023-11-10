import 'package:e_commerce/components/checkout/stepper_control_buttons.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/checkout/sector/address_step.dart';
import 'package:e_commerce/screens/checkout/sector/order_summary_step.dart';
import 'package:e_commerce/screens/checkout/sector/payment_step.dart';
import 'package:e_commerce/screens/checkout/sector/steps_header.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  Address? addressSelected;
  int activeStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        title: 'checkout'.tr(),
        hasMainIcons: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                StepsHeader(activeStep: activeStep),
                Visibility(
                  visible: activeStep == 0,
                  child: AddressStep(
                    updateAddress: (address) {
                      setState(() {
                        addressSelected = address;
                      });
                    },
                  ),
                ),
                Visibility(
                  visible: activeStep == 1,
                  child: OrderSummaryStep(addressSelected: addressSelected),
                ),
                Visibility(
                    visible: activeStep == 2,
                    child: PaymentStep(addressSelected: addressSelected)),
                StepperControlButtons(
                    next: incrementStep, back: decrementStep, index: activeStep)
              ],
            ),
          ),
        ),
      ),
    );
  }

  void incrementStep() {
    if (addressSelected == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('please_select_an_address'.tr())),
      );
      return;
    }
    setState(() {
      activeStep++;
    });
    //todo create order before payment
  }

  void decrementStep() {
    if (activeStep == 1) {
      addressSelected = null;
    }
    setState(() {
      activeStep--;
    });
  }
}
