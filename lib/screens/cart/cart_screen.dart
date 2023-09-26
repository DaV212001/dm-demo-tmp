import 'dart:async';

import 'package:e_commerce/components/bottom_cost_bar.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/cart.dart';
import '../../models/item.dart';
import '../../services/category_service.dart';
import '../../services/item_service.dart';
import 'component/cart_card.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  Future<List<Item>> getCartItems() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    final cartItems = Cart.decodeCartItems(jsonString);
    setState(() {
      Cart.items = cartItems;
    });
    return cartItems;
  }

  Future? _future;

  Future<dynamic> fetchData() async {
    try {
      final itemService = ItemService();
      final categoryService = CategoryService();
      final itemData = await itemService.fetchItemsWithBestDeals();
      final categoryData = await categoryService.fetchCategories();
      print("data fetched");
      return [itemData, categoryData];
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  void initState() {
    getCartItems();
    _future = fetchData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            // The Future completed successfully.
            return Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Shopping Cart",
                        style: TextStyle(
                          color: AppColors.greyDarker,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        "${Cart.num} item(s)",
                        style: const TextStyle(
                          color: AppColors.grey,
                          fontSize: 14,
                        ),
                      )
                    ],
                  ),
                ),
                body: ListView.builder(
                  itemCount: Cart.items.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 5),
                      child: CartCard(
                        itemIndex: index,
                        refresh: getCartItems(),
                      ),
                    );
                  },
                ),
                bottomNavigationBar: Visibility(
                    visible: Cart.items.isNotEmpty,
                    child: BottomCostBar(
                      label: "Checkout",
                      refresh: getCartItems(),
                    )));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: SpinKitCubeGrid(
                color: AppColors.primary,
                size: 100,
              ),
            );
          }
          return Center(child: ErrorCard(
            refresh: () {
              setState(() {
                getCartItems();
                _future = fetchData();
              });
            },
          ));
        });
  }
}
