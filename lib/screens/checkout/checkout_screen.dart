import 'dart:convert';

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

import '../../components/checkout/cart_item_list.dart';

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
  Future<dynamic> getQuantity(List<int> itemVariationIds) async {

    try {
      var response = await Cart.checkQuantity(itemVariationIds);
      List<dynamic> responseData = jsonDecode(response.body)["data"];
      var result = responseData.cast<int>().toList();

      print("Response checkQuantity: $result");
      return result;
      // Use the `result` List<int> here
    } catch (e) {
      // Handle any exceptions that occur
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
      "Order was not created",//Todo localization
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    Map<String, dynamic> orderData = await Cart.composeOrder(addressSelected!);

    // GET THE ITEMVARIATION IDS
    print("GET THE ITEMVARIATION IDS");

    List<int> itemVariationIds = Cart.getItemVariationIds(orderData);

    print("GET THE ITEMVARIATION IDS done $itemVariationIds");

    try {
      UserService service = UserService();
      // TODO check quantity
      print("check quantityResponse");
      List<int> quantityResponse = await getQuantity(itemVariationIds);
      print("quantityResponse $quantityResponse");

      List<Map<String, dynamic>> excessOrders= Cart.checkQuantities( quantityResponse , orderData);
      if(excessOrders == []){
        print("excessOrders $excessOrders");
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
      }else{
        print("excessOrders in if else $excessOrders");
        buildAlertQuantity(excessOrders);

        Navigator.of(context).pop();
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
    return false;
  }
  Widget buildAlertQuantity(List<Map<String, dynamic>> excessOrders){
    return AlertDialog(
      backgroundColor: Colors.white,
      content: Padding(
        padding: EdgeInsets.all(50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Decrease item quantities for "),
            ListView.builder(
              physics: BouncingScrollPhysics(),
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              itemCount: Cart.cartItems.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    for (var item in excessOrders)
                      Container(
                        child: Cart.cartItems[index].itemVariation_id == item['item_variation_id']
                            ? CheckoutCartItems(
                          item_name: Cart.cartItems[index].name,
                          item_quantity: Cart.cartItems[index].quantity.toString(),
                          item_price: Cart.cartItems[index].price.toString(),
                        )
                            : SizedBox.shrink(),
                      )
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
