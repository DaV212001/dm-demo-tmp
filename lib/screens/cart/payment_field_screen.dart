import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../components/button.dart';
import '../../utils/app_colors.dart';
import '../auth/components/phone_form_field.dart';
class PaymentField extends StatefulWidget {
  String payment_mode;
  String payment_instruction;
  PaymentField({super.key, required this.payment_mode, required this.payment_instruction});

  @override
  State<PaymentField> createState() => _PaymentFieldState();
}

class _PaymentFieldState extends State<PaymentField> {
  final phoneNumberController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          color: AppColors.primary,
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(widget.payment_mode, style: TextStyle(color: Colors.black)),
      ),
      body: Column(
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
                child: Row(
                  children: [
                    Expanded(child: Text(widget.payment_instruction))
                  ],
                ),
              )),
          PhoneFormField(controller: phoneNumberController),
          Button(
            text: 'submit'.tr(),
          press: () async {
              switch(widget.payment_mode){
                case 'Mobile Banking':
                  //TODO implement Mobile banking
                  break;
                case 'Hello Cash':
                //TODO implement Hello Cash
                  break;
                case 'Ebirr-coop':
                //TODO implement Ebirr-coop
                  break;
                case 'Cash':
                //TODO implement Cash
                  break;
                case 'Neged Bank':
                //TODO implement Neged Bank
                  break;
                case 'Awash Bank':
                //TODO implement Awash Bank
                  break;
                case 'Dashen Bank':
                //TODO implement Dashen Bank
                  break;
              }
          }
          )
        ],
      ),
    );
  }
}
