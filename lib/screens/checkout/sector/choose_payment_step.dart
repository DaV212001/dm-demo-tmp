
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

  Future? _future;

  Future<List<Payment>> fetchData() async {
    try {
      final service = PaymentService();
      final data = await service.fetchPayment();
      return data;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }


  // bool awaitResponse = false;
  bool isLoading = false;

  @override
  void initState() {
    _future = fetchData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _future,
        builder: (context, AsyncSnapshot<dynamic> snapshot) {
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
          return buildCheckout(snapshot.data as List<Payment>);
        });
  }

  Widget buildCheckout(List<Payment> payment) {
    return Visibility(
        visible: payment.length == 0,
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
