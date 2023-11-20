import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/screens/checkout/sector/stepper_control_buttons.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/checkout/sector/address_step.dart';
import 'package:e_commerce/screens/checkout/sector/order_summary_step.dart';
import 'package:e_commerce/screens/checkout/sector/payment_step.dart';
import 'package:e_commerce/screens/checkout/sector/steps_header.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/cart.dart';
import 'package:e_commerce/utils/screen_utils.dart';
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
  bool awaitResponse = false;
  bool showBackButton = true;
  late Future<List<Address>> addresses;

  Future<List<Address>> fetchData() async {
    try {
      final service = UserService();
      final data = await service.fetchAddress(0, true);
      return data;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }


  @override
  void initState() {
    super.initState();
    addresses = fetchData();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        title: 'checkout'.tr(),
        hasMainIcons: false,
      ),
      body: SafeArea(
        child: FutureBuilder<List<Address>>(
          future: addresses,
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
                        addresses = fetchData();
                      });
                    },
                  ));
            }
            return buildScreen(snapshot.data!);
          },
        ),
      ),
    );
  }
  Widget buildScreen(List<Address> addresses) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          children: [
            StepsHeader(activeStep: activeStep),
            Visibility(
              visible: activeStep == 0,
              child: AddressStep(
                addresses: addresses,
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
            // Visibility(
            //     visible: activeStep == 2,
            //     child: SuccessfulOrderStep()),
            Visibility(
                visible: activeStep == 2,
                child: PaymentStep(addressSelected: addressSelected)),
            StepperControlButtons(
                showBackButton: showBackButton,
                awaitResponse: awaitResponse,
                next: incrementStep,
                back: decrementStep,
                index: activeStep)
          ],
        ),
      ),
    );
  }
  Future<void> incrementStep() async {
    if (addressSelected == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('please_select_an_address'.tr())),
      );
      return;
    }
    if (activeStep == 1) {
      // right when create order is clicked in order summary screen
      bool createOrder = await composeAndSendMyOrder();
      if (!createOrder) {
        return;
      }
    } else if (activeStep == 2) {
      Navigator.of(context).popUntil((route) {
        return route.settings.name == '/checkout';
      });
      Navigator.of(context).pop();
    }
    setState(() {
      activeStep++;
    });
  }

  void decrementStep() {
    if (activeStep == 1) {
      addressSelected = null;
    }
    setState(() {
      activeStep--;
    });
  }

  Future<bool> composeAndSendMyOrder() async {
    setState(() {
      awaitResponse = true;
      showBackButton = false;
    });
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar failed = SnackBar(
        content: Text(
      "Order was not created",//Todo localization
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    Map<String, dynamic> orderData = await Cart.composeOrder(addressSelected!);
    try {
      UserService service = UserService();
      var response = await service.sendOrder(orderData);
      print(orderData);
      if (response.statusCode == 200) {
        setState(() {
          awaitResponse = false;
        });
        Cart.clearCart();
        return true;
      } else {
        setState(() {
          awaitResponse = false;
          showBackButton = true;
        });
        ScaffoldMessenger.of(context).showSnackBar(failed);
        return false;
      }
    } catch (e) {
      print(e);
      setState(() {
        awaitResponse = false;
        showBackButton = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(failed);
      return false;
    }
  }
}
