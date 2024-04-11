import 'dart:convert';

import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/order_info.dart';
import 'package:e_commerce/models/payment.dart';
import 'package:e_commerce/services/payment_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerifyPaymentFormScreen extends StatefulWidget {
  final Payment bank;
  final String reference;
  final OrderInfo orderInfo;

  const VerifyPaymentFormScreen(
      {super.key,
      required this.bank,
      required this.reference,
      required this.orderInfo});

  @override
  State<VerifyPaymentFormScreen> createState() => _VerifyDialogScreenState();
}

class _VerifyDialogScreenState extends State<VerifyPaymentFormScreen> {
  final referenceNo = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool awaitResponse = false;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
      appBar: MainAppBar(
        hasCartIcon: false,
        hasMainIcons: false,
        title: "verify_payment".tr(),
      ),
      body: Container(
        height: isTablet ? 600.h : 450.h,
        width: isTablet ? 275.w : 400.w,
        padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
        margin: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
                width: double.infinity,
                height: isTablet ? 105.h : 110.h,
                child: ClipRRect(
                  borderRadius: AppTheme.topBorderRadius,
                  child: CachedImage(
                    url: widget.bank.image,
                    fit: BoxFit.contain,
                  ),
                )),
            Text(
              widget.bank.name,
              style: TextStyle(
                color: theme.colorScheme.tertiary,
                fontWeight: FontWeight.bold,
                fontSize: 25.sp,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              "vp_form_text".tr(args: [
                widget.orderInfo.amount,
                widget.bank.accountNo.toString()
              ]),
              style: TextStyle(
                color: theme.colorScheme.tertiary,
                fontWeight: FontWeight.w400,
                fontSize: 15.sp,
              ),
              textAlign: TextAlign.center,
            ),
            Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        //Later change this to number only
                        controller: referenceNo,
                        style: isTablet ? AppTheme.inputFieldStyleTablet : null,
                        decoration: InputDecoration(
                          labelText: "bank_ref_no".tr(),
                          hintText: "-------------------",
                          border: OutlineInputBorder(),
                          errorStyle: isTablet
                              ? AppTheme.inputFieldErrorStyleTablet
                              : null,
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "code_is_required".tr();
                          }
                          return null;
                        }),
                    SizedBox(
                      height: 20.h,
                    ),
                    Button(
                        text: 'confirm_payment'.tr(),
                        press: () async {
                          if (formKey.currentState!.validate()) {
                            setState(() {
                              awaitResponse = true;
                            });
                            verify(referenceNo.text, widget.bank.id.toString(),
                                widget.reference);
                          }
                        }),
                  ],
                ))
          ],
        ),
      ),
    );
  }

  Future<void> verify(
      String bankReference, String bankId, String reference) async {
    try {
      final PaymentService service = PaymentService();
      final response = await service.verify(bankReference, bankId, reference);
      final jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        _handleSuccess(jsonData["message"]);
      } else {
        _handleFailure(jsonData["message"]);
      }
    } catch (e) {
      print(e);
      _handleFailure(e.toString());
    }
  }

  SnackBar _buildSnackBar(String message) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return SnackBar(
      content: Text(
        message,
        style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
      ),
    );
  }

  void _handleSuccess(String message) {
    final successSnackBar = _buildSnackBar(message);
    setState(() {
      awaitResponse = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(successSnackBar);
    Navigator.of(context).popUntil((route) {
      return route.settings.name == '/orders' ||  route.settings.name == '/main';
    });
  }

  void _handleFailure(String message) {
    setState(() {
      awaitResponse = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(_buildSnackBar(message));
  }
}
