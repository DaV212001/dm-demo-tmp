import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class BottomCostBar extends StatefulWidget {
  final bool isAvailable;
  final Item? item;
  final Future<List<Item>>?  refresh;

  const BottomCostBar({
    super.key,
    this.isAvailable = true,
    this.item,
    this.refresh
  });

  @override
  State<BottomCostBar> createState() => _BottomCostBarState();
}

class _BottomCostBarState extends State<BottomCostBar> {
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.lightPrimary,
        ),
        height: 80,
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: buildBottomAppBarContent()),
      ),
    );
  }

  Widget buildBottomAppBarContent() {
    if (widget.isAvailable) {
      //details
      String cost = Cart.getTotalPrice.toString();
      String deliveryText = "Delivery Charges: ETB 0";
      String buttonText = "Checkout";
      Function() buttonOnPress = () {};
      //if this is called on the item screen
      if (widget.item != null) {
        cost = widget.item!.price.toString();
        buttonText = "Add to cart";
        deliveryText = "Delivery Estimate: {Delivery date}";
        buttonOnPress = () {
          Cart.addItem(widget.item!);
        };
      }

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Total: ',
                    style: TextStyle(
                        fontSize: 18,
                        color: AppColors.greyDarker,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    cost,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Text(
                deliveryText,
                style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.grey,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
            ),
            onPressed: buttonOnPress,
            child: Text(buttonText),
          ),
        ],
      );
    } else {
      // out of stock
      return const Center(
        child: Text("Product Out Of Stock"),
      );
    }
  }
}
