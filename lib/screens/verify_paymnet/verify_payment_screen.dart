import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/pull_to_refresh.dart';
import 'package:e_commerce/models/order_info.dart';
import 'package:e_commerce/models/payment.dart';
import 'package:e_commerce/screens/verify_paymnet/sections/verify_payment_banks.dart';
import 'package:e_commerce/screens/verify_paymnet/sections/verify_payment_header.dart';
import 'package:e_commerce/services/payment_service.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class VerifyPaymentScreen extends StatefulWidget {
  final int popTimes;
  final String referenceNumber;

  const VerifyPaymentScreen(
      {super.key, required this.referenceNumber, required this.popTimes});

  @override
  State<VerifyPaymentScreen> createState() => _VerifyPaymentScreenState();
}

class _VerifyPaymentScreenState extends State<VerifyPaymentScreen> {
  Future? _future;

  @override
  void initState() {
    super.initState();
    _future = fetchData();
  }

  Future<dynamic> fetchData() async {
    try {
      final paymentService = PaymentService();
      final userService = UserService();
      final banks = await paymentService.fetchPayment("?exclude=Wallet");
      final orderInfo =
          await userService.fetchOrderByReference(widget.referenceNumber);
      return [orderInfo, banks];
    } catch (error) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
          hasCartIcon: false,
          hasMainIcons: false,
          title: "verify_payment".tr(),
        ),
        body: FutureBuilder(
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
              return buildVerifyScreen(
                snapshot.data[0] as OrderInfo,
                snapshot.data[1] as List<Payment>,
              );
            }));
  }

  Widget buildVerifyScreen(OrderInfo orderInfo, List<Payment> banks) {
    return RefreshWidget(
      child: SingleChildScrollView(
        child: Column(
          children: [
            VerifyPaymentHeader(orderInfo: orderInfo),
            VerifyPaymentBanks(
              banks: banks,
              orderInfo: orderInfo,
              reference: widget.referenceNumber,
              popTimes: widget.popTimes,
            )
          ],
        ),
      ),
      onRefresh: () async {
        setState(() {
          _future = fetchData();
        });
      },
    );
  }
}
