import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/phone_form_field.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PaymentFieldScreen extends StatefulWidget {
  final String payment_mode;
  final String payment_instruction;
  PaymentFieldScreen({super.key, required this.payment_mode, required this.payment_instruction});

  @override
  State<PaymentFieldScreen> createState() => _PaymentFieldScreenState();
}

class _PaymentFieldScreenState extends State<PaymentFieldScreen> {
  final phoneNumberController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        title: 'checkout'.tr(),
        hasMainIcons: false,
        hasSearchField: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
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
                      const Text('Payment Instructions\n', style: TextStyle(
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
            const Text('Please enter your phone number'),
            SizedBox(height: 5,),
            PhoneFormField(controller: phoneNumberController),
            Button(
                text: 'Submit',
                press: () async {
                  switch(widget.payment_mode){
                    case 'Mobile Banking':
                    //TODO implement Mobile banking using a function
                      break;
                    case 'Hello Cash':
                    //TODO implement Hello Cash using a function
                      break;
                    case 'Ebirr-coop':
                    //TODO implement Ebirr-coop using a function
                      break;
                    case 'Cash':
                    //TODO implement Cash using a function
                      break;
                    case 'Neged Bank':
                    //TODO implement Neged Bank using a function
                      break;
                    case 'Awash Bank':
                    //TODO implement Awash Bank using a function
                      break;
                    case 'Dashen Bank':
                    //TODO implement Dashen Bank using a function
                      break;
                  }
                }
            )
          ],
        ),
      ),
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
