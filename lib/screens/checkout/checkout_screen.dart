import 'dart:convert';

import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/checkout/payment_screen.dart';
import 'package:e_commerce/screens/checkout/sector/address_step.dart';
import 'package:e_commerce/screens/checkout/sector/alert_quantity.dart';
import 'package:e_commerce/screens/checkout/sector/alert_wallet.dart';
import 'package:e_commerce/screens/checkout/sector/choose_payment_step.dart';
import 'package:e_commerce/screens/checkout/sector/order_summary_step.dart';
import 'package:e_commerce/screens/checkout/sector/stepper_control_buttons.dart';
import 'package:e_commerce/screens/checkout/sector/steps_header.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/cart.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../models/payment.dart';
import '../../services/payment_service.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  Address? addressSelected;
  Payment? paymentSelected;
  int activeStep = 0;
  bool awaitResponse = false;
  bool showBackButton = true;
  bool isPaymentSuccessful = true;
  Future? _future;
  String url = "";

  Future<dynamic> fetchData() async {
    try {
      final addressService = UserService();
      final addressData = await addressService.fetchAddress(0, true);
      final paymentService = PaymentService();
      final paymentData = await paymentService.fetchPayment();
      return [addressData, paymentData];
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
          title: 'checkout'.tr(),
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
            return buildScreen(snapshot.data[0] as List<Address>,
                snapshot.data[1] as List<Payment>);
          },
        )));
  }

  Widget buildScreen(List<Address> addresses, List<Payment> payment) {
    // TODO CHANGE MY WALLETS ID AND ADD IMAGE FOR MY WALLET
    Payment wallet = Payment(id: -1000, isActive: true, image: '', name: 'from_my_wallet'.tr());
    if (!payment.any((payment) => payment.id == wallet.id)) {
      payment.insert(0, wallet);
    }
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          children: [
            StepsHeader(activeStep: activeStep, isWallet: false),
            Visibility(
              visible: activeStep == 0,
              child: AddressStep(
                addresses: addresses,
                updateAddress: (address) {
                  setState(() {
                    addressSelected = address;
                  });
                },
                refresh: () {
                  setState(() {
                    _future = fetchData();
                  });
                },
              ),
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
                },
              ),
            ),
            Visibility(
              visible: activeStep == 2,
              child: OrderSummaryStep(
                  addressSelected: addressSelected,
                  paymentSelected: paymentSelected),
            ),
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
    if (activeStep == 0 && addressSelected == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('please_select_an_address'.tr())),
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
      bool createOrder = await composeAndSendMyOrder();
      if (createOrder) {
        await pushNewScreen(
          context,
          screen: PaymentScreen(url: url),
          pageTransitionAnimation: PageTransitionAnimation.cupertino,
        );
        Navigator.of(context).popUntil((route) {
          return route.settings.name == '/checkout';
        });
        Navigator.of(context).pop();
      }
    }
    if (activeStep != 2) {
      setState(() {
        activeStep++;
      });
    }
  }

  void decrementStep() {
    if (activeStep == 1) {
      addressSelected = null;
    }
    if (activeStep == 2) {
      paymentSelected = null;
    }
    setState(() {
      activeStep--;
    });
  }

  Future<dynamic> getQuantity(List<int> itemVariationIds) async {
    try {
      var response = await Cart.checkQuantity(itemVariationIds);
      List<dynamic> responseData = jsonDecode(response.body)["data"];
      var result = responseData.cast<int>().toList();
      return result;
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<bool> composeAndSendMyOrder() async {
    setState(() {
      awaitResponse = true;
      showBackButton = false;
    });
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar failed = SnackBar(
        content: Text(
      "order_was_created".tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    Map<String, dynamic> orderData =
        await Cart.composeOrder(addressSelected!, paymentSelected!);
    List<int> itemVariationIds = Cart.getItemVariationIds(orderData);

    try {
      UserService service = UserService();
      List<int> quantityResponse = await getQuantity(itemVariationIds);
      List<Map<String, dynamic>> excessOrders =
          Cart.checkQuantities(quantityResponse, orderData);

      if (excessOrders.length > 0) {
        setState(() {
          awaitResponse = false;
          showBackButton = true;
        });
        print("excessOrders $excessOrders");
        await showDialog(
          context: context,
          builder: (context) {
            return WillPopScope(
              onWillPop: () async {
                if (true) {}
                return true;
              },
              child: Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                backgroundColor: Theme.of(context).cardColor,
                child: AlertQuantity(
                    quantityResponse: quantityResponse,
                    excessOrders: excessOrders),
              ),
            );
          },
        );
        Navigator.of(context).pop();
      }
      // TODO CHECK WHETHER Wallet balance is less than Cart.getToBeDisplayedTotalPrice
      // if(Wallet balance is less than Cart.getToBeDisplayedTotalPrice){
      //   await showDialog(
      //     context: context,
      //     builder: (context) {
      //       return WillPopScope(
      //         onWillPop: () async {
      //           if (true) {}
      //           return true;
      //         },
      //         child: Dialog(
      //             shape: RoundedRectangleBorder(
      //               borderRadius: BorderRadius.circular(20.r),
      //             ),
      //             backgroundColor: Theme.of(context).cardColor,
      //             child: AlertWallet()
      //         ),
      //       );
      //     },
      //   );
      // Navigator.of(context).pop();
      // }
      print("excessOrders $excessOrders");
      var response = await service.sendOrder(orderData);
      print("status code ${response.statusCode}");
      if (response.statusCode == 200) {
        setState(() {
          awaitResponse = false;
          // TODO THE PAYMENT JSON BODY MIGHT CHANGE SO HEADS UP HERE
          if (jsonDecode(response.body)["payment"]["data"]["checkout_url"] !=
              null) {
            url = jsonDecode(response.body)["payment"]["data"]["checkout_url"];
          }
          Cart.clearCart();
        });
        if (jsonDecode(response.body)["payment"]["data"]["checkout_url"] !=
            null) {
          return true;
        }
        return false;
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
