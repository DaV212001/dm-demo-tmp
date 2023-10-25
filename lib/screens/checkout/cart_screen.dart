//
//
import 'dart:convert';

import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/models/item.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../models/item_cart.dart';
import '../../services/order_service.dart';

class CartScreen extends StatefulWidget {

  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {


  @override
  void initState() {
    super.initState();
    // Cart.fetchDataInCartScreen();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(30.0),
            child: MaterialButton(
                onPressed: () async{
                  print("Send order");
                  OrderService service = OrderService();
                  print("Cart.orderItemVariations = ${Cart.orderItemVariations}");
                  print("Sending Cart.orderItemVariations");
                  var response = await service.sendOrder(
                      Cart.orderItemVariations
                  );
                  print("statusCode = ${response.statusCode}");
                },child: Text("Send")),
          )
        ],
      )
      ,
    );
  }

}



// import 'dart:async';
// import 'package:e_commerce/components/bottom_cost_bar.dart';
// import 'package:e_commerce/components/checkout/cart_card.dart';
// import 'package:e_commerce/components/error_card.dart';
// import 'package:e_commerce/components/loading.dart';
// import 'package:e_commerce/models/cart.dart';
// import 'package:e_commerce/models/item.dart';
// import 'package:e_commerce/screens/auth/login_screen.dart';
// import 'package:e_commerce/screens/checkout/checkout_screen.dart';
// import 'package:e_commerce/services/authorization_service.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../models/to_be_displayed.dart';
//
// class CartScreen extends StatefulWidget {
//   const CartScreen({super.key});
//
//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }
//
// class _CartScreenState extends State<CartScreen> {
//   Future<List<ToBeDisplayed>> getCartItems() async {
//     final sharedPreferences = await SharedPreferences.getInstance();
//     final jsonString = sharedPreferences.getString('toDisplayedItems') ?? '[]';
//     final cartItems = Cart.decodeToBeDisplayed(jsonString);
//     setState(() {
//       Cart.toBeDisplayed = cartItems;
//     });
//     return cartItems;
//   }
//
//   Future? _future;
//
//   @override
//   void initState() {
//     _future = getCartItems();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     ThemeData theme = Theme.of(context);
//     return Scaffold(
//       appBar: AppBar(
//         leadingWidth: 0,
//         leading: SizedBox.shrink(),
//         backgroundColor: theme.scaffoldBackgroundColor,
//         elevation: 0,
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "shopping_cart".tr(),
//               style: TextStyle(
//                 color: theme.colorScheme.secondaryContainer,
//                 fontSize: 18,
//               ),
//             ),
//             Text(
//               Cart.toBeDisplayedCount.toString() + "item_s".tr(),
//               style: TextStyle(
//                 color: theme.unselectedWidgetColor,
//                 fontSize: 14,
//               ),
//             )
//           ],
//         ),
//
//       ),
//       body: FutureBuilder(
//           future: _future,
//           builder: (context, snapshot) {
//             if (snapshot.hasData) {
//               if(Cart.toBeDisplayedCount == 0) {
//                 return Center(child: ErrorCard(
//                   refresh: () {
//                     setState(() {
//                       getCartItems();
//                       _future = getCartItems();
//                     });
//                   }, errorType: 'empty_cart',
//                 ));
//               }
//               return Scaffold(
//                   body: ListView.builder(
//                     itemCount: Cart.toBeDisplayed.length,
//                     itemBuilder: (context, index) {
//                       return Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 5, vertical: 5),
//                         child: CartCard(
//                           itemIndex: index,
//                           refresh: (int x) {
//                             setState(() {
//                               _future = getCartItems();
//                             });
//                           },
//                         ),
//                       );
//                     },
//                   ),
//                   bottomNavigationBar: Visibility(
//                       visible: Cart.toBeDisplayed.isNotEmpty,
//                       child: BottomCostBar(
//                         buttonLabel: "checkout".tr(),
//                         deliveryText: "delivery_charges".tr(),
//                         price: Cart.getToBeDisplayedTotalPrice,
//                         refresh: (void x) {
//                           setState(() {
//                             _future = getCartItems();
//                           });
//                         },
//                         onClick: () async {
//                           bool loggedIn = await AuthService.isUserLoggedIn();
//                           if (loggedIn) {
//                             pushNewScreenWithRouteSettings(
//                               context,
//                               settings: RouteSettings(name: '/checkout'),
//                               screen: CheckoutScreen(),
//                               withNavBar: false,
//                               pageTransitionAnimation: PageTransitionAnimation.cupertino,
//                             );
//                           } else {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text("login_before_checking_out".tr()),
//                               ),
//                             );
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const LoginScreen(),
//                               ),
//                             );
//                           }
//                         },
//                       )));
//             }
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Loading();
//             }
//             // if(snapshot.hasError){
//             //   throw snapshot.error!;//TODO REMOVE THIS ONCE FINISHED DEBUTING
//             // }
//             return Center(child: ErrorCard(
//               refresh: () {
//                 setState(() {
//                   getCartItems();
//                   _future = getCartItems();
//                 });
//               }, errorType: '',
//             ));
//           }),
//     );
//   }
// }
