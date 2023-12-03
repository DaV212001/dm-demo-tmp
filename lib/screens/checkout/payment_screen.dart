import 'package:e_commerce/components/main_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class PaymentScreen extends StatefulWidget {
  final String url;
  final Function(bool)? isPaymentSuccessful;
  const PaymentScreen({super.key, required this.url, this.isPaymentSuccessful});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  @override
  void dispose() {
    // TODO CHECK WHETHER PAYMENT SUCCESSFUL OR NOT RETURN TRUE OR FALSE
    print("CHECK WHETHER PAYMENT IS SUCCESSFUL OR NOT in PaymentScreen");
    widget.isPaymentSuccessful!(true);
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        title: "Web view",
        hasMainIcons: false,
      ),
      body: InAppWebView(
          initialUrlRequest: URLRequest(url: Uri.parse(widget.url))),
    );
  }
}
