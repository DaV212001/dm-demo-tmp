import 'dart:convert';

import 'package:e_commerce/screens/wallet/section/stepper_controller_buttons.dart';
import 'package:e_commerce/screens/wallet/section/wallet_summary.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../components/custom_form_field.dart';
import '../../components/error_card.dart';
import '../../components/loading.dart';
import '../../components/main_app_bar.dart';
import '../../models/payment.dart';
import '../../services/payment_service.dart';
import '../../services/user_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/screen_utils.dart';
import '../checkout/payment_screen.dart';
import '../checkout/sector/choose_payment_step.dart';
import '../checkout/sector/steps_header.dart';

class MakeDeposit extends StatefulWidget {
  const MakeDeposit({super.key});

  @override
  State<MakeDeposit> createState() => _MakeDepositState();
}

class _MakeDepositState extends State<MakeDeposit> {
  Payment? paymentSelected;
  int activeStep = 0;
  TextEditingController amount = TextEditingController();
  bool awaitResponse = false;
  bool showBackButton = true;
  String url = "";
  Future? _future;

  Future<dynamic> fetchData() async {
    try {
      final paymentService = PaymentService();
      final paymentData = await paymentService.fetchPayment("?exclude=Wallet");
      return paymentData;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  void initState() {
    super.initState();
    _future = fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
          title: 'wallet'.tr(),
          hasMainIcons: false,
        ),
        body: SafeArea(
            child: FutureBuilder(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Loading();
            }
            if (snapshot.hasError) {
              return Center(
                  child: ErrorCard(
                errorType: snapshot.error.toString(),
                refresh: () {
                  setState(() {
                    _future = fetchData();
                  });
                },
              ));
            }
            return buildScreen(snapshot.data as List<Payment>);
          },
        )));
  }

  Widget buildScreen(List<Payment> payment) {
    return SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(children: [
              StepsHeader(activeStep: activeStep, isWallet: true),
              Visibility(
                visible: activeStep == 0,
                child: CustomFormField(
                    controller: amount,
                    name: 'amount_to_deposit'.tr(),
                    hint: "100",
                    required: false,
                    minLines: 1,
                    maxLines: 2),
              ),
              Visibility(
                  visible: activeStep == 1,
                  child: ChoosePaymentStep(
                      payment: payment,
                      refresh: () {
                        setState(() {
                          _future = fetchData();
                        });
                      },
                      updatePayment: (payment) {
                        setState(() {
                          paymentSelected = payment;
                        });
                      })),
              Visibility(
                visible: activeStep == 2,
                child: WalletSummaryStep(
                    amount: amount.text, paymentSelected: paymentSelected),
              ),
              SizedBox(height: 10.h),
              WalletStepperControlButtons(
                  showBackButton: showBackButton,
                  awaitResponse: awaitResponse,
                  next: incrementStep,
                  back: decrementStep,
                  index: activeStep)
            ])));
  }

  Future<void> incrementStep() async {
    if (activeStep == 0 && amount.text == "") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('please_enter_amount_to_deposit'.tr())),
      );
      return;
    }
    int deposit_amount = int.parse(amount.text);
    if (activeStep == 0 && deposit_amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('please_enter_a_valid_amount'.tr())),
      );
      return;
    }
    if (activeStep == 1 && paymentSelected == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('please_select_a_payment_method'.tr())),
      );
      return;
    }
    if (activeStep == 2) {
      setState(() {
        awaitResponse = true;
      });
      UserService service = UserService();
      var response =
          await service.make_deposit(paymentSelected!.id, amount.text);
      makeDeposit(response);
    }
    if (activeStep != 2) {
      setState(() {
        activeStep++;
      });
    }
  }

  void decrementStep() {
    if (activeStep == 1) {
      amount.text = "";
    }
    if (activeStep == 2) {
      paymentSelected = null;
    }
    setState(() {
      activeStep--;
    });
  }

  void makeDeposit(var response) async {
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar failed = SnackBar(
        content: Text(
      "make_deposit_failed".tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    // SnackBar successful = SnackBar(
    //     content: Text(
    //       "make_deposit_successful".tr(),
    //       style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    //     ));
    if (response.statusCode == 200) {
      setState(() {
        awaitResponse = false;
        if (jsonDecode(response.body)["payment"]["data"]["checkout_url"] !=
            null) {
          url = jsonDecode(response.body)["payment"]["data"]["checkout_url"];
        }
      });
      print("checkout url $url");
      await pushNewScreen(
        context,
        screen: PaymentScreen(url: url),
        pageTransitionAnimation: PageTransitionAnimation.cupertino,
      );
      Navigator.of(context).pop();
    } else {
      setState(() {
        awaitResponse = false;
        showBackButton = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(failed);
    }
  }
}
