import 'dart:convert';

import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/checkout/payment_screen.dart';
import 'package:e_commerce/screens/checkout/sector/address_step.dart';
import 'package:e_commerce/screens/checkout/sector/alert_quantity.dart';
import 'package:e_commerce/screens/checkout/sector/choose_payment_step.dart';
import 'package:e_commerce/screens/checkout/sector/failed_purchase.dart';
import 'package:e_commerce/screens/checkout/sector/order_summary_step.dart';
import 'package:e_commerce/screens/checkout/sector/payment_step.dart';
import 'package:e_commerce/screens/checkout/sector/stepper_control_buttons.dart';
import 'package:e_commerce/screens/checkout/sector/steps_header.dart';
import 'package:e_commerce/screens/checkout/sector/successful_order_step.dart';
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
            return buildScreen(snapshot.data[0] as List<Address>, snapshot.data[1] as List<Payment>);
          },
        )));
  }

  Widget buildScreen(List<Address> addresses, List<Payment> payment) {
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
                refresh: () {
                  setState(() {
                    _future = fetchData();
                  });
                },
              ),
            ),
            // TODO IF WALLET IS CREATED THEN ADD IT HERE WITH THE ChoosePaymentStep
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
                    print("payment");
                    print(payment?.id);
                    print(payment?.name);
                    print("paymentSelected");
                    print(paymentSelected?.id);
                    print(paymentSelected?.name);
                  });
                },
              ),
            ),
            Visibility(
              visible: activeStep == 2,
              child: OrderSummaryStep(addressSelected: addressSelected, paymentSelected: paymentSelected),
            ),
            Visibility(
                visible: activeStep == 3 && isPaymentSuccessful,
                child: SuccessfulOrderStep()),
            Visibility(
                visible: activeStep == 3 && isPaymentSuccessful == false,
                child: FailedPurchase()),
            // Visibility(
            //     visible: activeStep == 3,
            //     child: PaymentScreen(url: url, isPaymentSuccessful: (value){
            //       isPaymentSuccessful = value;
            //     })),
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
  void setPayment(bool value){
    print("setPayment to $value");
    setState(() {
      isPaymentSuccessful = value;
    });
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
      // right when create order is clicked in order summary screen
      bool createOrder = await composeAndSendMyOrder();
      if (createOrder) {
      await pushNewScreen(
        context,
        screen: PaymentScreen(url: url, isPaymentSuccessful: (value){
          setPayment(value);
        }),
        pageTransitionAnimation: PageTransitionAnimation.cupertino,
      );
      print("WEB VIEW COMPLETE");
      print("isPaymentSuccessful $isPaymentSuccessful");
      // TODO CHECK WHETHER PAYMENT IS SUCCESSFUL OR NOT
      if(isPaymentSuccessful){
        // TODO if payment is successful clear the cart
        Cart.clearCart();
      }else{
        // TODO if payment failed show failed screen
      }
    }else{
        return;
      }
    }
    if(activeStep == 3){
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

      print("Response checkQuantity: $result");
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
    print("Order Creation started");
    Map<String, dynamic> orderData = await Cart.composeOrder(addressSelected!, paymentSelected!);
    print("Order Created");
    List<int> itemVariationIds = Cart.getItemVariationIds(orderData);

    try {
      UserService service = UserService();
      // TODO check quantity
      print("check quantityResponse");
      List<int> quantityResponse = await getQuantity(itemVariationIds);
      print("quantityResponse $quantityResponse");

      List<Map<String, dynamic>> excessOrders =
          Cart.checkQuantities(quantityResponse, orderData);

      if (excessOrders.length > 0) {
        setState(() {
          awaitResponse = false;
          showBackButton = true;
        });
        print("excessOrders in if else $excessOrders");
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
        print("navigation");
        Navigator.of(context).pop();
      }

      print("excessOrders $excessOrders");
      var response = await service.sendOrder(orderData);
      print("status code ${response.statusCode}");
      if (response.statusCode == 200) {
        setState(() {
          awaitResponse = false;
          // TODO THE PAYMENT JSON BODY MIGHT CHANGE SO HEADS UP HERE
          url = jsonDecode(response.body)["payment"]["data"]["checkout_url"];
        });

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
