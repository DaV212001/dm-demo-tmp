import 'dart:async';

import 'package:e_commerce/components/bottom_cost_bar.dart';
import 'package:e_commerce/screens/auth/login_screen.dart';
import 'package:e_commerce/screens/checkout/checkout_screen.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/utils/cart.dart';
import 'package:e_commerce/utils/refresher.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../components/checkout/cart_card.dart';
import '../../components/error_card.dart';
import '../../components/loading.dart';
import '../../models/cart_items.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  Future? _future;

  Future<List<CartItems>> getCartItems() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    final cartItems = Cart.decodeCartItems(jsonString);
    setState(() {
      Cart.cartItems = cartItems;
    });
    return cartItems;
  }

  @override
  void initState() {
    _future = getCartItems();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        appBar: AppBar(
          leadingWidth: 0,
          leading: SizedBox.shrink(),
          backgroundColor: theme.scaffoldBackgroundColor,
          elevation: 0,
          toolbarHeight: 50.h,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "shopping_cart".tr(),
                style: TextStyle(
                  color: theme.colorScheme.secondaryContainer,
                  fontSize: isTablet ? 16.sp : 18.sp,
                ),
              ),
              Text(
                Cart.cartItemCount.toString() + "item_s".tr(),
                style: TextStyle(
                  color: theme.unselectedWidgetColor,
                  fontSize: 14.sp,
                ),
              )
            ],
          ),
        ),
        body: Consumer<Refresher>(builder: (context, notifier, child) {
          if (notifier.shouldRefreshCart) {
            _future = getCartItems();
            notifier.resetCartRefresh();
          }
          return FutureBuilder(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  if (Cart.cartItemCount == 0) {
                    return Center(
                        child: ErrorCard(
                      refresh: () {
                        setState(() {
                          getCartItems();
                          _future = getCartItems();
                        });
                      },
                      errorType: 'empty_cart',
                    ));
                  }
                  return Scaffold(
                      body: ListView.builder(
                        itemCount: Cart.cartItems.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 5.w, vertical: 5.h),
                            child: CartCard(
                              itemIndex: index,
                              refresh: (int x) {
                                setState(() {
                                  _future = getCartItems();
                                });
                              },
                            ),
                          );
                        },
                      ),
                      bottomNavigationBar: Visibility(
                          visible: Cart.cartItems.isNotEmpty,
                          child: BottomCostBar(
                            buttonLabel: "checkout".tr(),
                            deliveryText: "delivery_charges".tr(),
                            price: Cart.getToBeDisplayedTotalPrice,
                            refresh: (void x) {
                              setState(() {
                                _future = getCartItems();
                              });
                            },
                            onClick: () async {
                              bool loggedIn =
                                  await AuthService.isUserLoggedIn();
                              if (loggedIn) {
                                pushNewScreenWithRouteSettings(
                                  context,
                                  settings: RouteSettings(name: '/checkout'),
                                  screen: CheckoutScreen(),
                                  withNavBar: false,
                                  pageTransitionAnimation:
                                      PageTransitionAnimation.cupertino,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:
                                        Text("login_before_checking_out".tr()),
                                  ),
                                );
                                pushNewScreen(
                                  context,
                                  screen: LoginScreen(),
                                  withNavBar: false,
                                  pageTransitionAnimation:
                                      PageTransitionAnimation.cupertino,
                                );
                              }
                            },
                          )));
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Loading();
                }
                // if(snapshot.hasError){
                //   throw snapshot.error!;//TODO REMOVE THIS ONCE FINISHED DEBUTING
                // }
                return Center(
                    child: ErrorCard(
                  refresh: () {
                    setState(() {
                      getCartItems();
                      _future = getCartItems();
                    });
                  },
                  errorType: '',
                ));
              });
        }));
  }
}
