import 'package:e_commerce/components/checkout/cart_item_list.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/utils/cart.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/checkout/delivery_item_list.dart';
import '../../../models/payment.dart';
import 'package:custom_radio_grouped_button/custom_radio_grouped_button.dart';

class OrderSummaryStep extends StatefulWidget {
  final Address? addressSelected;
  final Payment? paymentSelected;
  final Function(double) calculateTotalPrice;
  final double distanceInKiloMeter;

  OrderSummaryStep({super.key,
  this.addressSelected,
  this.paymentSelected,
  required this.calculateTotalPrice,
  required this.distanceInKiloMeter
  });

  @override
  State<OrderSummaryStep> createState() => _OrderSummaryStepState();
}

class _OrderSummaryStepState extends State<OrderSummaryStep> {
  bool withDelivery = true;
  double priceWithoutDelivery = 0;
  double variablePrice = 0;
  @override
  void initState() {
    // TODO: implement initState
    priceWithoutDelivery = Cart.getTotalPriceWithDelivery(false, 0);
    variablePrice = Cart.getTotalPriceWithDelivery(true, widget.distanceInKiloMeter);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    TextStyle styleTitle = TextStyle(
      fontSize: 15.sp,
      fontWeight: FontWeight.bold,
    );
    TextStyle styleOther = TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
        color: theme.unselectedWidgetColor);
    TextStyle styleOtherBolder =
        TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold);
    return Column(
      children: [
        Container(
          margin: EdgeInsets.all(6),
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: Colors.black)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'delivery'.tr(),
                style: styleTitle,
              ),
              SizedBox(height: 5.h),
              Text(
                '${widget.addressSelected?.region ?? ""},'
                    ' ${widget.addressSelected?.city ?? ""},'
                    ' ${widget.addressSelected?.country ?? ""}',
                style: styleOther,
              ),
              customDivider(),
              Text(
                'payment_method'.tr(),
                style: styleTitle,
              ),
              SizedBox(height: 5.h),
              Text(
                widget.paymentSelected!.name,
                style: styleOther,
              ),
              customDivider(),
              Text(
                'order_list'.tr(),
                style: styleTitle,
              ),
              for (var item in Cart.cartItems)
                CheckoutCartItems(
                  item_name: item.name,
                  item_quantity: item.quantity.toString(),
                  item_price: item.price.toString(),
                ),
              customDivider(),
              Text(
                'delivery'.tr(),
                style: styleTitle,
              ),
              for (var item in Cart.cartItems)
                DeliverySelected(
                  item_name: item.name,
                  delivery_name: item.deliveryName == ""? "Nan": item.deliveryName,
                  delivery_price: item.distancePrice.toString()
                ),
              customDivider(),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('shipping_fee'.tr(), style: styleOtherBolder),
                Text('etb'.tr(args: [Cart.getDeliveryFee(widget.distanceInKiloMeter).toString()]), style: styleOtherBolder)

              ]),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'order_total'.tr(),
                    style: styleOtherBolder,
                  ),
                  Text('etb'.tr(args: [priceWithoutDelivery.toString()]),
                      style: styleOtherBolder)
                ],
              ),
              customDivider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'total'.tr(),
                    style: styleOtherBolder,
                  ),
                  Text('etb'.tr(args: [variablePrice.toString()]),
                      style: styleOtherBolder),
                ],
              )
            ],
          ),
        ),
        CustomRadioButton(
          defaultSelected: "Without Delivery",
          autoWidth: true,
          padding: 4,
          elevation: 0,
          absoluteZeroSpacing: true,
          unSelectedColor: Theme.of(context).canvasColor,
          buttonLables: [
            'with_delivery'.tr(),
            'without_delivery'.tr(),
          ],
          buttonValues: [
            'With Delivery',
            'Without Delivery',
          ],
          buttonTextStyle: ButtonTextStyle(
              selectedColor: Colors.white,
              unSelectedColor: Colors.white,
              textStyle: TextStyle(fontSize: 16)),
          radioButtonValue: (value) async {
            print(value);
            double price = 0;
            if(value == "With Delivery"){
              variablePrice = Cart.getTotalPriceWithDelivery(true, widget.distanceInKiloMeter);
              price = variablePrice;
              print("With Delivery = $price");
            }else{
              variablePrice = Cart.getTotalPriceWithDelivery(false, 0);
              price = priceWithoutDelivery;
              print("Without Delivery = $price");
            }
            widget.calculateTotalPrice(price);
          },
          selectedColor: Theme.of(context).primaryColor,
        ),
        SizedBox(height: 10.h)

      ],
    );
  }

  Widget customDivider() {
    return Column(
      children: [
        SizedBox(height: 15.h),
        Divider(
          color: Theme.of(context).colorScheme.secondaryContainer,
          height: 2,
          thickness: 1,
        ),
        SizedBox(height: 15.h),
      ],
    );
  }
}
