import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/checkout/addresses_radio_button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/address/add_edit_address_screen.dart';
import 'package:e_commerce/screens/checkout/sector/stepper_three.dart';
import 'package:e_commerce/screens/checkout/sector/stepper_two.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

// state: activePhase <= 1 ? StepState.editing : StepState.complete,
class _CheckoutScreenState extends State<CheckoutScreen> {
  Address? addressSelected;
  bool isAddressSelected = false;
  int activePhase = 0;
  List<Step> stepperList() => [
        Step(
            isActive: activePhase >= 0,
            title: Text('delivery'.tr()),
            content: Center(
              child: Column(
                children: [
                  AddressRadioButton(
                    onAddressSelected: (value) {
                      setState(() {
                        print(value);
                        isAddressSelected = value;
                      });
                    },
                    addressSelected: (value) {
                      setState(() {
                        addressSelected = value;
                      });
                    },
                  ),
                  Divider(
                    thickness: 1,
                    height: 1,
                    color: Colors.grey,
                  ),
                  shipping()
                ],
              ),
            )),
        Step(
            isActive: activePhase >= 1,
            title: Text('summary'.tr()),
            content: StepperTwo(addressSelected: addressSelected)),
        Step(
          title: Text('payment'.tr()),
          isActive: activePhase >= 2,
          content: StepperThree(
              addressSelected: addressSelected,
              activePhase: (value) {
            setState(() {
              activePhase = 1;
            });
          }),
        )
      ];

  void customOnStepContinue() {
    if (activePhase < (stepperList().length - 1)) {
      if (activePhase == 0) {
        if (isAddressSelected) {
          activePhase++;
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('please_select_an_address'.tr())),
          );
        }
      } else {
        activePhase++;
      }
    }
    setState(() {});
  }

  void customOnStepBack() {
    activePhase--;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    Widget customControlsBuilder(context, details) {
      return (activePhase == 0
          ? Button(
        text: 'continue'.tr(),
        press: customOnStepContinue,
      )
          : activePhase == 1
          ? Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Button(
              text: 'back'.tr(),
              press: customOnStepBack,
              width: 175.w,
            ),
            Button(
              text: 'confirm'.tr(),
              press: customOnStepContinue,
              width: 175.w,
            )
          ])
          : SizedBox());
    }
    return Scaffold(
      appBar: MainAppBar(
        title: 'checkout'.tr(),
      ),
      body: Stepper(
        onStepTapped: (index) {
          if (isAddressSelected) {
            setState(() {
              activePhase = index;
            });
          }else{
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('please_select_an_address'.tr())),
            );
          }
        },
        stepIconBuilder: (stepIndex, stepState) {
          switch (stepIndex) {
            case 0:
              return Container(
                  child: activePhase < 1
                      ? Icon(
                    Icons.local_shipping,
                    grade: 1.1,
                    color: theme.primaryColor,
                  )
                      : Icon(
                    Icons.check_circle,
                    grade: 1.1,
                    color: theme.primaryColor,
                  ));
            case 1:
              return Container(
                  child: activePhase < 2
                      ? Icon(
                    Icons.list,
                    grade: 1.1,
                    color: theme.primaryColor,
                  )
                      : Icon(
                    Icons.check_circle,
                    grade: 1.1,
                    color: theme.primaryColor,
                  ));
            case 2:
              return Container(
                  child: activePhase < 3
                      ? Icon(
                    Icons.payment,
                    grade: 1.1,
                    color: theme.primaryColor,
                  )
                      : Icon(
                    Icons.check_circle,
                    grade: 1.1,
                    color: theme.primaryColor,
                  ));
            default:
              return null;
          }
        },
        elevation: 2,
        type: StepperType.horizontal,
        steps: stepperList(),
        currentStep: activePhase,
        controlsBuilder: customControlsBuilder,
        connectorColor: MaterialStatePropertyAll(theme.colorScheme.tertiary),
      ),
    );
  }

  Widget shipping(){
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'shipping_billing'.tr(),
          style: TextStyle(
            fontSize: isTablet? 12.sp : 15.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextButton(
            child: Text("add_address".tr(),
                style: TextStyle(color: theme.primaryColor, fontSize: isTablet? 12.sp : 14.sp)),
            onPressed: () {
              pushNewScreenWithRouteSettings(
                context,
                settings: RouteSettings(name: '/add_edit_address'),
                screen: AddEditAddressScreen(),
                withNavBar: false,
                pageTransitionAnimation: PageTransitionAnimation.cupertino,
              );
            })
      ],
    );
  }
}
