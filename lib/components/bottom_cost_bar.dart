import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/auth/login_screen.dart';
import 'package:e_commerce/screens/cart/order_screen.dart';
import 'package:e_commerce/screens/cart/payment_mode_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BottomCostBar extends StatelessWidget {
  final int selectedAvailableVariation;
  final Item? item;
  final ValueChanged<Null>? refresh;
  final String label;

  const BottomCostBar({
    super.key,
    this.selectedAvailableVariation = 0,
    this.item,
    this.refresh, required this.label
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
      String deliveryText = "delivery_charges".tr();
      String buttonText = label;
      Function() buttonOnPress = () async{
        final sharedPreferences = await SharedPreferences.getInstance();
        var access_token = sharedPreferences.getString('access_token');
        var obtainedEmail = sharedPreferences.getString('email');
        var token = User.token;

        if (obtainedEmail != null || access_token != null) {
          if(label == "continue".tr()){
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const PaymentMode()));
          }
          else if(label == "checkout".tr()){
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const OrderPage()));
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(
              content: Text("login_before_checking_out".tr()),
            ),
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const LoginScreen(),
            ),
          );
        }
      };

      //if this is called on the item screen
      if (item != null) {
        cost =
            item!.price.toString();
        deliveryText = "delivery_estimate".tr(args: ["Date"]);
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
                    'total'.tr(),
                    style: TextStyle(
                        fontSize: ScreenUtils.isTablet(context) ? 20 : 18,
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
      return Center(
        child: Text("unavailable_message".tr(),
          textAlign: TextAlign.center,
        ),
      );
    }
  }
}
