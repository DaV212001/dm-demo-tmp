import 'dart:convert';

import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/checkout/sector/successful_purchase.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../models/address.dart';
import 'failed_purchase.dart';

class PaymentFieldScreen extends StatefulWidget {
  final Address? addressSelected;
  final String payment_mode;
  final String payment_instruction;
  final Function(bool)? selectedScreen;

  PaymentFieldScreen(
      {super.key,
      required this.payment_mode,
      required this.payment_instruction,
      this.selectedScreen,
      this.addressSelected});

  @override
  State<PaymentFieldScreen> createState() => _PaymentFieldScreenState();
}

class _PaymentFieldScreenState extends State<PaymentFieldScreen> {
  Future<http.Response> composeAndSendMyOrder() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    List<dynamic> cartItemsList = jsonDecode(jsonString);
    List<Map<String, dynamic>> myOrders = cartItemsList.map((item) {
      return {
        "item_variation_id": item["itemVariation_id"],
        "quantity": item["quantity"],
        "location": "location",
        "location_id": 2,
        "latitude": "latitude",
        "longitude": "longitude",
      };
    }).toList();

    Map<String, dynamic> orderDetails = {
      "total_price": "1000",
      "orders": myOrders,
    };

    print(orderDetails);
    // List<Map<String, dynamic>> myOrders = cartItemsList.map((item) {
    //   return {
    //     "item_variation_id": item["itemVariation_id"],
    //     "quantity": item["quantity"],
    //   };
    // }).toList();
    //
    // // TODO FROM THE widget.addressSelected get all the location,location_id,longitude, and latitude
    // // TODO and put it inside the for loop below
    // // TODO String location = widget.addressSelected.location
    // // TODO int location_id = widget.addressSelected.location_id
    // // TODO String longitude = widget.addressSelected.longitude
    // // TODO String latitude = widget.addressSelected.latitude
    //
    // for (int i = 0; i < myOrders.length; i++) {
    //   myOrders[i]["location"] = "My Location";
    //   myOrders[i]["location_id"] = 1;
    //   myOrders[i]["longitude"] = "1.23456";
    //   myOrders[i]["latitude"] = "2.34567";
    // }
    // print(myOrders);
    UserService service = UserService();

    var res = await service.sendOrder(orderDetails);

    if (res.statusCode == 200) {
      print("res.statusCode sent ${res.statusCode}");
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Order Sent")));
    }
    return res;
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MaterialButton(onPressed: composeAndSendMyOrder, child: Text("Send")),
        Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              border: Border(
                  right: BorderSide(color: theme.primaryColor, width: 2),
                  left: BorderSide(color: theme.primaryColor, width: 2),
                  bottom: BorderSide(color: theme.primaryColor, width: 2),
                  top: BorderSide(color: theme.primaryColor, width: 2)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('payment_instructions'.tr(),
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Expanded(child: Text(widget.payment_instruction)),
                    ],
                  ),
                  customDivider()
                ],
              ),
            )),
        SizedBox(
          height: 15.h,
        ),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Button(
              width: 175.w,
              text: 'cancel'.tr(),
              press: () {
                setState(() {
                  widget.selectedScreen!(false);
                });
              }),
          Button(
              width: 175.w,
              text: 'submit'.tr(),
              press: () async {
                switch (widget.payment_mode) {
                  case 'Chapa':
                    _launchUrl(
                        "http://checkout.chapa.co/checkout/web/payment/PL-ueFSJ9MF623g",
                        ScreenUtils.isTablet(context));
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SuccessfulPurchase()));
                    //TODO implement Mobile banking using a function
                    break;
                  case 'SahayPay':
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SuccessfulPurchase()));
                    //TODO implement Mobile banking using a function
                    break;
                  case 'Hello Cash':
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SuccessfulPurchase()));
                    //TODO implement Hello Cash using a function
                    break;
                  case 'Ebirr-coop':
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SuccessfulPurchase()));
                    //TODO implement Ebirr-coop using a function
                    break;
                  case 'Neged Bank':
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => FailedPurchase()));
                    //TODO implement Neged Bank using a function
                    break;
                  case 'Awash Bank':
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => FailedPurchase()));
                    //TODO implement Awash Bank using a function
                    break;
                  case 'Dashen Bank':
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => FailedPurchase()));
                    //TODO implement Dashen Bank using a function
                    break;
                }
              })
        ])
      ],
    );
  }

  Widget customDivider() {
    return const Column(
      children: [
        SizedBox(height: 5),
        Divider(height: 2, thickness: 2),
        SizedBox(height: 5),
      ],
    );
  }

  Future<void> _launchUrl(String url, bool isTablet) async {
    final Uri _url = Uri.parse(url);
    if (!await launchUrl(_url)) {
      SnackBar(
          content: Text(
        'open_link_failed'.tr(),
        style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
      ));
    }
  }
}
