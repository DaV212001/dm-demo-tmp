import 'dart:async';

import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/cart/section/order_page.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/cart.dart';
import '../../models/item.dart';
import '../../services/category_service.dart';
import '../../services/item_service.dart';
import 'component/cart_card.dart';
import 'component/total_checkout.dart';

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
  var num = 0;
  late Timer timer;

  void getCartItemCounts() {//Later find a better way
    setState(() {
      Cart.updateItemCount();
      num = Cart.num;
    });
  }
  @override
  void initState() {
    // TODO: implement initState
    getCartItemCounts();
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
              appBar: MainAppBar(title: "Shopping Cart\n${Cart.num} item(s)"),
              body: ListView.builder(
                itemCount: Cart.items.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: CartCard(
                        title: Cart.items[index].name,
                        price: Cart.items[index].price.toString(),
                        thumbnailUrl: Cart.items[index].thumbnailUrl,
                        quantity: Cart.items[index].quantity,
                        delete: ()  async{
                          final sharedPreferences = await SharedPreferences.getInstance();
                          final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
                          final carts = Cart.decodeCartItems(jsonString);
                          Cart.items = carts;

                          Cart.items.remove(Cart.items[index]);
                          Cart.updateItemCount();
                          final jsonString0 = Cart.encodeCartItems(Cart.items);
                          await sharedPreferences.setString('cartItems', jsonString0);
                          getCartItems();
                        },
                        decrement: () async{
                          final sharedPreferences = await SharedPreferences.getInstance();
                          final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
                          final carts = Cart.decodeCartItems(jsonString);
                          Cart.items = carts;
                          Cart.items[index].quantity--;
                          if(Cart.items[index].quantity == 0){
                            Cart.items.remove(Cart.items[index]);
                          }
                          Cart.updateItemCount();
                          final jsonString0 = Cart.encodeCartItems(Cart.items);
                          await sharedPreferences.setString('cartItems', jsonString0);
                          getCartItems();
                        },
                        increment: () async{
                          final sharedPreferences = await SharedPreferences.getInstance();
                          final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
                          final carts = Cart.decodeCartItems(jsonString);
                          Cart.items = carts;
                          Cart.items[index].quantity++;
                          Cart.updateItemCount();
                          final jsonString0 = Cart.encodeCartItems(Cart.items);
                          await sharedPreferences.setString('cartItems', jsonString0);
                          getCartItems();
                        }
                    ),
                  );
                },
              ),
              bottomNavigationBar: TotalAndCheckout(
                  label: 'Checkout',
                  press: (){
                    if(Cart.items.length == 0){
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please add an item to the cart.')),
                      );
                    }else{
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const OrderPage()));
                    }

                  })
          );
        } else if (snapshot.hasError) {
          // The Future failed.
          return Text('Error: ${snapshot.error}');
        } else {
          // The Future is still in progress.
          return const Center(
            child: SpinKitCubeGrid(
              color: AppColors.primary,
              size: 100,
            ),
          );
        }
      },
    );

  }
}
