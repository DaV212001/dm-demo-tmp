import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/models/item.dart';
import 'package:flutter/material.dart';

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
    return Card(
      elevation: 2,
      child: Stack(children: [
        Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 10, left: 5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(5),
                    bottomLeft: Radius.circular(5)),
                child: Image.network(
                  item.thumbnail,
                  fit: BoxFit.fill,
                  height: 100,
                  width: 110,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  // name description, and row of price and quantity selector
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 235,
                      child: Text(
                        item.name,
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: theme.colorScheme.primary),
                      ),
                    ),
                    Visibility(
                      replacement: const SizedBox(
                        height: 10,
                      ),
                      visible: item.description != null,
                      child: SizedBox(
                        width: 235,
                        child: Text(
                          item.description ?? "",
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.black),
                        ),
                      ),
                    ),
                    Row(
                      //prise and quantity selector
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item.price.toString()),
                        Row(
                          //quantity selector
                          children: [
                            IconButton(
                                icon: const Icon(
                                  Icons.remove,
                                  size: 30,
                                ),
                                onPressed: () {
                                  Cart.decrementItemAtIndex(cartIndex);
                                  widget.refresh(0);
                                }),
                            Text(item.quantity.toString()),
                            IconButton(
                                icon: const Icon(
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
          right: 0,
          child: IconButton(
            icon: Icon(
              Icons.delete,
              color: theme.colorScheme.error
            ),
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
