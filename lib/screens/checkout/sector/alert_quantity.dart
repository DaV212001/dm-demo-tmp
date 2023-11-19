import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../components/checkout/cart_item_list.dart';
import '../../../utils/cart.dart';
import '../../../utils/screen_utils.dart';
class AlertQuantity extends StatelessWidget {
  List<int> quantityResponse;
  List<Map<String, dynamic>> excessOrders;
  AlertQuantity({super.key, required this.excessOrders, required this.quantityResponse});

  @override
  Widget build(BuildContext context) {
    TextStyle _style = TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
        color: Theme.of(context).unselectedWidgetColor
    );
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Container(
      height: isTablet ? 600.h : 450.h,
      width: isTablet ? 275.w : 400.w,
      padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
      margin: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SvgPicture.asset(
            "assets/images/errors/empty_cart.svg",
            height: isTablet ? 250.h : 200.h,
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemCount: excessOrders.length,
            itemBuilder: (context, index) {
              final excessOrder = excessOrders[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(child: index == 0?
                  Text('Can you please decrease the quantities to the available',style: _style,)
                      :SizedBox.shrink()),
                  Container(child: index == 0?
                  Divider(thickness: 1, height: 1,)
                      :SizedBox.shrink()),
                  SizedBox(height: 10,),
                  Text('Item Name: ${excessOrder['item_name']}',style: _style,),
                  SizedBox(height: 5,),
                  Text('Item Price: ${excessOrder['item_price']}',style: _style,),
                  SizedBox(height: 5,),
                  Text('Item Quantity: ${excessOrder['item_quantity']}',style: _style,),
                  SizedBox(height: 5,),
                  Text('Quantity Available: ${excessOrder['quantityInDatabase']}',style: _style,),
                  Divider(thickness: 1, height: 1,)
                ],
              );
            },
          ),
          TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                "decrease".tr(),
                style: TextStyle(
                    color: theme.primaryColor,
                    fontSize: 14.sp),
              ))
        ],
      ),
    );
  }
}
