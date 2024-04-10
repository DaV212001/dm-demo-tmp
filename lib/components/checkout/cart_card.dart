import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/utils/cart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/cart_items.dart';

class CartCard extends StatefulWidget {
  final int itemIndex;
  final ValueChanged<int> refresh;

  const CartCard({
    Key? key,
    required this.itemIndex,
    required this.refresh,
  }) : super(key: key);

  @override
  State<CartCard> createState() => _CartCardState();
}

class _CartCardState extends State<CartCard> {
  @override
  Widget build(BuildContext context) {
    CartItems item = Cart.getItemToBeDisplayedAtIndex(widget.itemIndex);
    int cartIndex = widget.itemIndex;
    final ThemeData theme = Theme.of(context);
    print("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");
    print(item.thumbnail);
    return Card(
      color: theme.cardColor,
      elevation: 0,
      child: Stack(children: [
        Padding(
          padding: EdgeInsets.only(top: 10.h, bottom: 10.h, left: 5.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5.r),
                    bottomLeft: Radius.circular(5.r)),
                child: SizedBox(
                  height: 100,
                  width: 110,
                  child: CachedImage(
                    url: item.thumbnail,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  // name description, and row of price and quantity selector
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 235.w,
                      child: Text(
                        item.name,
                        style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                            color: theme.colorScheme.primary),
                      ),
                    ),
                    SizedBox(
                      width: 235.w,
                      child: Text(
                        item.description,
                        style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w300,
                            color: theme.colorScheme.tertiary),
                      ),
                    ),
                    Row(
                      //prise and quantity selector
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item.price.toString(),
                            style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: theme.colorScheme.tertiary)),
                        Row(
                          //quantity selector
                          children: [
                            IconButton(
                                icon: Icon(
                                  Icons.remove,
                                  size: 30,
                                ),
                                onPressed: () {
                                  Cart.decrementItemAtIndex(cartIndex);
                                  widget.refresh(0);
                                }),
                            Text(item.quantity.toString(),
                                style: TextStyle(
                                    fontSize: 13.sp,
                                    color: theme.colorScheme.tertiary)),
                            IconButton(
                                icon: Icon(
                                  Icons.add,
                                  size: 30,
                                ),
                                onPressed: () {
                                  Cart.incrementItemAtIndex(cartIndex);
                                  widget.refresh(0);
                                },
                                color: theme.colorScheme.primary),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          right: 5,
          child: IconButton(
            icon: Icon(Icons.delete, color: theme.colorScheme.error),
            onPressed: () {
              print("pressed delete item");
              print(Cart.cartItems[cartIndex].itemVariation_id);
              Cart.removeItemAtIndex(cartIndex);
              widget.refresh(0);
            },
          ),
        ),
      ]),
    );
  }
}
