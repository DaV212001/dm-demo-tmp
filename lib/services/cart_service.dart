import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart.dart';
import '../models/item.dart';

class CartService{
 void deleteCart(Item item) async {
   final sharedPreferences = await SharedPreferences.getInstance();
   final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
   final carts = Cart.decodeCartItems(jsonString);
   Cart.items = carts;
    print(item.name);
   Cart.items.remove(item);
   Cart.updateItemCount();
   final jsonString0 = Cart.encodeCartItems(Cart.items);
   await sharedPreferences.setString('cartItems', jsonString0);
 }
 static void decrementCart(Item item) async {
   final sharedPreferences = await SharedPreferences.getInstance();
   final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
   final carts = Cart.decodeCartItems(jsonString);
   // Cart.items = carts;
   // Cart.items[index].quantity--;
   // if(Cart.items[index].quantity == 0){
   //   Cart.items.remove(Cart.items[index]);
   // }
   Cart.updateItemCount();
   final jsonString0 = Cart.encodeCartItems(Cart.items);
   await sharedPreferences.setString('cartItems', jsonString0);
 }
}