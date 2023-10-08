import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/phone_form_field.dart';
import 'package:e_commerce/screens/checkout/failed_purchase.dart';
import 'package:e_commerce/screens/checkout/successful_purchase.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PaymentFieldScreen extends StatefulWidget {
  final String payment_mode;
  final String payment_instruction;
  late Function(bool)? selectedScreen;
  PaymentFieldScreen({super.key, required this.payment_mode, required this.payment_instruction, this.selectedScreen});

  @override
  State<PaymentFieldScreen> createState() => _PaymentFieldScreenState();
}

class _PaymentFieldScreenState extends State<PaymentFieldScreen> {
  final phoneNumberController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  border: const Border(
                      right: BorderSide(
                          color: AppColors.primary,
                          width: 2),
                      left: BorderSide(
                          color: AppColors.primary,
                          width: 2),
                      bottom: BorderSide(
                          color: AppColors.primary,
                          width: 2),
                      top: BorderSide(
                          color: AppColors.primary,
                          width: 2)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('payment_instructions'.tr(), style: TextStyle(
                        fontWeight: FontWeight.bold
                      )),
                      Row(
                        children: [
                          Expanded(child: Text(widget.payment_instruction)),
                        ],
                      ),
                      customDivider()
                    ],
                  ),
                )),
            customDivider(),
            Text('enter_phone_number'.tr()),
            SizedBox(height: 5,),
            PhoneFormField(controller: phoneNumberController),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Button(
                      text: 'cancel'.tr(),
                      press: (){
                       setState(() {
                         widget.selectedScreen!(false);
                       });
                      }),
                  Button(
                      text: 'submit'.tr(),
                      press: () async {

                        switch(widget.payment_mode){
                          case 'SahayPay':
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        SuccessfulPurchase()));
                          //TODO implement Mobile banking using a function
                            break;
                          case 'Hello Cash':
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        SuccessfulPurchase()));
                          //TODO implement Hello Cash using a function
                            break;
                          case 'Ebirr-coop':
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        SuccessfulPurchase()));
                          //TODO implement Ebirr-coop using a function
                            break;
                          case 'Neged Bank':
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        FailedPurchase()));
                          //TODO implement Neged Bank using a function
                            break;
                          case 'Awash Bank':
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        FailedPurchase()));
                          //TODO implement Awash Bank using a function
                            break;
                          case 'Dashen Bank':
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        FailedPurchase()));
                          //TODO implement Dashen Bank using a function
                            break;
                        }
                      }
                  )
                ])

          ],
        );
  }
  Widget customDivider(){
    return const Column(
      children: [
        SizedBox(height: 5),
        Divider(
            height: 2,
            thickness: 2
        ),
        SizedBox(height: 5),
      ],
    );
  }
}
