import 'dart:convert';

import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/checkout/payment_screen.dart';
import 'package:e_commerce/screens/checkout/sector/address_step.dart';
import 'package:e_commerce/screens/checkout/sector/alert_quantity.dart';
import 'package:e_commerce/screens/checkout/sector/choose_payment_step.dart';
import 'package:e_commerce/screens/checkout/sector/order_summary_step.dart';
import 'package:e_commerce/screens/checkout/sector/stepper_control_buttons.dart';
import 'package:e_commerce/screens/checkout/sector/steps_header.dart';
import 'package:e_commerce/screens/verify_paymnet/verify_payment_screen.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/cart.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../models/payment.dart';
import '../../services/payment_service.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  //Todo refactor code
  Address? addressSelected;
  Payment? paymentSelected;
  int activeStep = 0;
  double totalPrice = 0;
  double distanceInKiloMeter = 0;
  bool awaitResponse = false;
  bool showBackButton = true;
  bool isPaymentSuccessful = true;
  Future? _future;
  String url = "";
  String reference = "";

  Future<dynamic> fetchData() async {
    try {
      final addressService = UserService();
      final addressData = await addressService.fetchAddress(0, true);
      final paymentService = PaymentService();
      final paymentData = await paymentService.fetchPayment("");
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
                  paymentSelected: paymentSelected,
                  calculateTotalPrice: (total) {
                    print("TOTAL = $total");
                    setState(() {
                      totalPrice = total;
                    });
                    print("totalPrice = $totalPrice");
                  },
                  distanceInKiloMeter: distanceInKiloMeter),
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

  Future<void> getTotalDistance() async {
    double lat2 = 9.016664170302331; //DIGITAL MERKATO OFFICE LATITUDE
    double lon2 = 38.74439464943214; //DIGITAL MERKATO OFFICE LONGITUDE

    print("Calculating");
    double distanceInMeter = await Geolocator.distanceBetween(
        addressSelected!.latLng!.latitude,
        addressSelected!.latLng!.longitude,
        lat2,
        lon2);

    print(addressSelected!.latLng!.latitude);
    print(addressSelected!.latLng!.longitude);
    print(distanceInMeter);
    distanceInKiloMeter = distanceInMeter / 1000;
  }

  Future<void> incrementStep() async {
    if (activeStep == 0 && addressSelected != null) {
      getTotalDistance();
    }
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
        if (url != "") {
          await pushNewScreen(
            context,
            screen: PaymentScreen(url: url),
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
          Navigator.of(context).popUntil((route) {
            return route.settings.name == '/checkout';
          });
        }
        if (reference != ""){
          print("trying to push");
          await pushNewScreen(
            context,
            screen: VerifyPaymentScreen(
              referenceNumber: reference,
            ),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        }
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
    try {
      _setLoadingState();

      final orderData = await Cart.composeOrder(
          addressSelected!, paymentSelected!, totalPrice, distanceInKiloMeter);
      final itemVariationIds = Cart.getItemVariationIds(orderData);

      final service = UserService();
      final quantityResponse = await getQuantity(itemVariationIds);
      final excessOrders = Cart.checkQuantities(quantityResponse, orderData);

      if (excessOrders.isNotEmpty) {
        _handleExcessOrders(quantityResponse, excessOrders);
        return false;
      }
      // TODO: Check Wallet balance and show alert if needed
      final response = await service.sendOrder(orderData);
      print("hereeeeeeeeeeeeeeeeeeeeeeeeeeee");
      if (response.statusCode == 200) {
        _handleSuccessfulOrder(response);
        print("sucessssssssssssssssssssssssssssssssss");
        print("reference"+  reference);
        return true;
      } else {
        _handleFailedOrder(response);
        return false;
      }
    } catch (e) {
      _handleException(e);
      return false;
    }
  }

  void _setLoadingState() {
    setState(() {
      awaitResponse = true;
      showBackButton = false;
    });
  }

  SnackBar _buildSnackBar(String message) {
    final isTablet = ScreenUtils.isTablet(context);
    return SnackBar(
      content: Text(
        message,
        style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
      ),
    );
  }

  void _handleExcessOrders(List<int> quantityResponse,
      List<Map<String, dynamic>> excessOrders) async {
    _resetLoadingState();
    print("excessOrders $excessOrders");
    await showDialog(
      context: context,
      builder: (context) => WillPopScope(
        onWillPop: () async => true,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          backgroundColor: Theme.of(context).cardColor,
          child: AlertQuantity(
            quantityResponse: quantityResponse,
            excessOrders: excessOrders,
          ),
        ),
      ),
    );
    Navigator.of(context).pop();
  }

  void _handleSuccessfulOrder(dynamic response) {
    Cart.clearCart();
    ScaffoldMessenger.of(context)
        .showSnackBar(_buildSnackBar("order_was_created".tr()));
    if (jsonDecode(response.body)["data"]["bank_id"] != 1 &&
        jsonDecode(response.body)["data"]["bank_id"] != 2) {
      reference = jsonDecode(response.body)["data"]["payment_reference"];
    } else if (jsonDecode(response.body)["payment"]["data"]["checkout_url"] !=
        null) {
      url = jsonDecode(response.body)["payment"]["data"]["checkout_url"];
    } else {
      Navigator.of(context).pop();
    }
    _resetLoadingState();
  }

  void _handleFailedOrder(dynamic response) {
    _resetLoadingState();
    final message = jsonDecode(response.body)["message"];
    ScaffoldMessenger.of(context).showSnackBar(_buildSnackBar(message));
  }

  void _handleException(dynamic e) {
    _resetLoadingState();
    ScaffoldMessenger.of(context).showSnackBar(_buildSnackBar(e.toString()));
  }

  void _resetLoadingState() {
    setState(() {
      awaitResponse = false;
      showBackButton = true;
    });
  }
}
