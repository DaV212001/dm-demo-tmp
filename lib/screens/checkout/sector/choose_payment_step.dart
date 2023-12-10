
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/checkout/payment_radio_button.dart';
import '../../../components/error_card.dart';
import '../../../components/loading.dart';
import '../../../models/payment.dart';
import '../../../services/payment_service.dart';

class ChoosePaymentStep extends StatefulWidget {
  final List<Payment> payment;
  final Function(Payment) updatePayment;
  final Function() refresh;

  const ChoosePaymentStep(
      {super.key,
        required this.updatePayment,
        required this.payment,
        required this.refresh});

  @override
  State<ChoosePaymentStep> createState() => _ChoosePaymentStepState();
}

class _ChoosePaymentStepState extends State<ChoosePaymentStep> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Visibility(
        visible: widget.payment.length == 0,
        child: Center(
            child: Text("No Banks")), //TODO USE SVG
        replacement: Padding(
          padding: EdgeInsets.only(bottom: 15.h),
          child: Center(
            child: ListView(
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              physics: BouncingScrollPhysics(),
              children: [
                PaymentRadioButton(
                  payment: widget.payment,
                  refresh: widget.refresh,
                  onPaymentSelected: (value) {},
                  paymentSelected: (value) {
                    print("on Step");
                    print(value.id);
                    print(value.name);
                    widget.updatePayment(value);
                  },
                ),
                Divider(
                  thickness: 1,
                  height: 1,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ));
  }


  Widget gap(BuildContext context) {
    return SizedBox(
      height: 20.h,
    );
  }


}
