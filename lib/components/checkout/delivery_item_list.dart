import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/cart.dart';
import 'cart_item_list.dart';


class DeliverySelected extends StatefulWidget {
  final String delivery_name;
  final String delivery_price;
  final String item_name;
  DeliverySelected({super.key,
    required this.delivery_name,
    required this.delivery_price,
    required this.item_name});

  @override
  State<DeliverySelected> createState() => _DeliverySelectedState();
}

class _DeliverySelectedState extends State<DeliverySelected> {
  @override
  Widget build(BuildContext context) {
    TextStyle _style = TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
        color: Theme.of(context).unselectedWidgetColor
    );
    return  Padding(
      padding: const EdgeInsets.only(top:8.0),
      child: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(child: Text(widget.item_name, style: _style),),
          Expanded(child: Text('${widget.delivery_name}', style: _style,)),
          Text('etb'.tr(args:[widget.delivery_price]), style: _style,)
        ],
      ),
    );
  }
}
