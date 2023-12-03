
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/payment.dart';
import '../../theme/app_theme.dart';
import '../cached_image.dart';

class PaymentRadioButton extends StatefulWidget {
  final List<Payment> payment;
  final Function(bool) onPaymentSelected;
  final Function(Payment)? paymentSelected;
  final Function() refresh;

  PaymentRadioButton(
      {Key? key,
        required this.onPaymentSelected,
        this.paymentSelected,
        required this.payment,
        required this.refresh})
      : super(key: key);

  @override
  State<PaymentRadioButton> createState() => _PaymentRadioButtonState();
}

class _PaymentRadioButtonState extends State<PaymentRadioButton> {
  Payment? _radioValue;
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.payment.map((address) {
        return buildTile(address);
      }).toList(),
    );
  }

  Widget buildTile(Payment payment) {
    final bool isTablet = ScreenUtils.isTablet(context);
    // final ThemeData theme = Theme.of(context);
    // TextStyle _style = TextStyle(
    //     fontSize: 14.sp, color: Theme.of(context).colorScheme.tertiary);
    List<Widget> children;
      children = [
        Container(
            width: isTablet ? 105.h : 110.h,
            height: isTablet ? 85.h : 80.h,
            child: ClipRRect(
              borderRadius: AppTheme.topBorderRadius,
              child: CachedImage(
                url: payment.image,
                fit: BoxFit.fill
              ),
            )),
        SizedBox(width: 10.w,),
        Text(
          payment.name!,
          style:
          TextStyle(fontSize: 16.sp, color: Theme.of(context).primaryColor),
        )
      ];

    return RadioListTile<Payment>(
      title: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: children,////////TODO
            ),
          )
        ],
      ),
      value: payment,
      groupValue: _radioValue,
      onChanged: (value) {
        setState(() {
          _radioValue = value;
          widget.paymentSelected!(_radioValue!);
          widget.onPaymentSelected(true);
          print("radio button");
          print(value?.id);
          print(value?.name);
        });
      },
    );
  }
}
