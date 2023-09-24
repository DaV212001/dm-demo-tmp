import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class BottomCostBar extends StatelessWidget {
  final int selectedAvailableVariation;
  final Item? item;
  final Future<List<Item>>? refresh;

  const BottomCostBar({
    super.key,
    this.selectedAvailableVariation = 0,
    this.item,
    this.refresh
  });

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
            child: buildBottomAppBarContent(context)),
      ),
    );
  }

  Widget buildBottomAppBarContent(BuildContext context) {
    if (selectedAvailableVariation >= 0) {
      //when item is passed and selected variation exists
      // or when nothing is passed and we are using this to show total estimate

      //details
      String cost = Cart.getTotalPrice.toString();
      String deliveryText = "Delivery Charges: ETB 0";
      String buttonText = "Checkout";
      Function() buttonOnPress = () {};

      //if this is called on the item screen
      if (item != null) {
        cost = item!.itemVariations![selectedAvailableVariation].price.toString();
        buttonText = "Add to cart";
        deliveryText = "Delivery Estimate: {Delivery date}";
        buttonOnPress = () {
          Cart.addItem(item!);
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
                  Text(
                    'Total: ',
                    style: TextStyle(
                        fontSize: ScreenUtils.isTablet(context) ? 20 :18,
                        color: AppColors.greyDarker,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    cost,
                    style: TextStyle(
                        fontSize: ScreenUtils.isTablet(context) ? 20 : 18,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Text(
                deliveryText,
                style: TextStyle(
                    fontSize: ScreenUtils.isTablet(context) ? 20 : 14,
                    color: AppColors.grey,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              fixedSize: Size(
                ScreenUtils.isTablet(context) ? 200 : 130,
                ScreenUtils.isTablet(context) ? 50 : 35
              )
            ),
            onPressed: buttonOnPress,
            child: Text(
                buttonText,
                style: TextStyle(
                  fontSize: ScreenUtils.isTablet(context) ? 22 : 18,
                ),
            ),
          ),
        ],
      );
    } else {
      // out of stock
      return const Center(
        child: Text("Product currently unavailable.\n"
            "Please select a different variation",
          textAlign: TextAlign.center,
        ),
      );
    }
  }
}
