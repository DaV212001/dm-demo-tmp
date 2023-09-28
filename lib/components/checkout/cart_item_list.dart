import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class CheckoutCartItems extends StatefulWidget {
  final String item_name;
  final String item_price;
  final String item_quantity;
  CheckoutCartItems({super.key, required this.item_name, required this.item_quantity, required this.item_price});

  @override
  State<CheckoutCartItems> createState() => _CheckoutCartItemsState();
}

class _CheckoutCartItemsState extends State<CheckoutCartItems> {
  TextStyle _style = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.greyDarker
  );
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(top:8.0),
      child: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(child: Text(widget.item_name, style: _style),),
          Expanded(child: Text('x${widget.item_quantity}', style: _style,)),
          Text('etb'.tr(args:[widget.item_price]), style: _style,)
        ],
      ),
    );
  }
}
