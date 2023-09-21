import 'dart:async';

import 'package:e_commerce/services/cart_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/cart.dart';
import '../../models/item.dart';
import '../../services/category_service.dart';
import '../../services/item_service.dart';
import 'component/cart_card.dart';
import 'package:http/http.dart' as http;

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
  void getcount1(){
    if (mounted) {
      setState(() {
        Cart.updateItemCount();
        num = Cart.num;
      });
    }

    Timer(Duration(milliseconds: 1), () {
      getcount2();
    });
  }
  void getcount2(){
    Cart.updateItemCount();
    Timer(Duration(milliseconds: 1), () {
      getcount1();
    });
  }
  @override
  void initState() {
    // TODO: implement initState
   // Cart.getCartItems();
    setState(() {
      num = Cart.num;
    });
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

              appBar: AppBar(
                title: Text("Shopping Cart\n${num} item(s)", style: TextStyle(color: AppColors.greyDarker, fontSize: 21),),
                backgroundColor: Colors.transparent,
                elevation: 0,
              ),
              body: ListView.builder(
                itemCount: Cart.items.length,
                itemBuilder: (context, index) {
                  return CartCard(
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
                  );
                },
              ),
              bottomNavigationBar: BottomAppBar(

                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.lightPrimary,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))
                  ),
                  height: 80,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total: ${Cart.getTotalPrice.toString()}',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                          ),
                          onPressed: () {
// TODO: Implement checkout functionality=
                          },
                          child: const Text('Checkout'),
                        ),
                      ],
                    )
                  ),
                ),
              )
          );
        } else if (snapshot.hasError) {
          // The Future failed.
          return Text('Error: ${snapshot.error}');
        } else {
          // The Future is still in progress.
          return Center(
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
