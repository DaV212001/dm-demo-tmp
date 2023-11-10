import 'package:e_commerce/components/checkout/circular_payment_card.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentMethods extends StatelessWidget {
  final List<Map<String, dynamic>> methods;

  PaymentMethods({
    super.key,
    required this.methods,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle _style = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.bold,
    );
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
        "Payment methods",
        style: _style,
      ), //Todo localization
      SizedBox(height: 5),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (var method in methods)
            CircularPaymentCard(
              payment_name: method["payment_name"],
              image_url: method["image_url"],
              press: () {
                _launchUrl(
                    method["url"],
                    ScreenUtils.isTablet(context));
              },
            )
        ],
      ),
      customDivider(),
    ]);
  }

  Widget customDivider() {
    return const Column(
      children: [
        SizedBox(height: 15),
        Divider(height: 2, thickness: 2),
        SizedBox(height: 15),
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
