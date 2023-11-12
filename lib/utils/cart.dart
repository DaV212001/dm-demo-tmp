import 'dart:convert';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/cart_items.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Cart {

  static List<CartItems> cartItems = [];
  static var cartItemCount = 0;

  static CartItems getItemToBeDisplayedAtIndex(int index) {
    return cartItems[index];
  }

  static double get getToBeDisplayedTotalPrice {
    double total = 0.0;
    for (CartItems toDisplay in cartItems) {
      total += toDisplay.price * toDisplay.quantity;
    }
    return total;
  }

  static void updateItemCount() {
    cartItemCount = 0;
    for (CartItems item in cartItems) {
      cartItemCount += item.quantity;
    }
  }

  static String encodeCartItems(List<CartItems> cartItems) {
    return json
        .encode(Cart.cartItems.map((cartItem) => cartItem.toJson()).toList());
  }

  static List<CartItems> decodeCartItems(String jsonString) {
    final cartItems = json.decode(jsonString) as List<dynamic>;
    return cartItems.map((cartItem) => CartItems.fromJson(cartItem)).toList();
  }

  static Future<List<CartItems>> getCartItems() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    final cartItems = Cart.decodeCartItems(jsonString);
    Cart.cartItems = cartItems;
    return cartItems;
  }

  static double get getTotalPrice {
    double total = 0.0;
    for (CartItems item in cartItems) {
      total += item.price * item.quantity;
    }
    return total;
  }

  static void AddToCart(
      int selectedItemVariation,
      int item_id,
      int itemVariation_id,
      double price,
      String name,
      String thumbnail,
      String description
      ) async{

    CartItems toDisplay = CartItems(
        price: price,
        name: name,
        item_id: item_id,
        itemVariation_id: itemVariation_id,
        selectedItemVariation: selectedItemVariation,
        thumbnail: thumbnail,
        description: description
    );

    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';

    cartItems = decodeCartItems(jsonString);
    int index = cartItems.indexWhere((itemInCart) =>
    itemInCart.itemVariation_id == toDisplay.itemVariation_id);
    // If the item already exists in the cart, increment its quantity.
    if (index >= 0) {
      cartItems[index].quantity++;
    } else {
      // Add the item to the cart with a quantity of 1.
      toDisplay.quantity = 1;
      cartItems.add(toDisplay);
    }
    updateItemCount();
    updateSharedPreference();

  }


  static CartItems getItemAtIndex(int index) {
    return cartItems[index];
  }

  static void incrementItemAtIndex(int index) {
    cartItems[index].quantity++;
    updateItemCount();
    updateSharedPreference();
  }

  static void decrementItemAtIndex(int index) {
    cartItems[index].quantity--;
    if (cartItems[index].quantity == 0) {
      cartItems.remove(cartItems[index]);
    }
    updateItemCount();
    updateSharedPreference();
  }

  static void removeItemAtIndex(int index) {
    cartItems.remove(cartItems[index]);
    updateItemCount();
    updateSharedPreference();
  }

  static updateSharedPreference() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString0 = encodeCartItems(cartItems);
    print("updateSharedPreference $jsonString0");
    await sharedPreferences.setString('cartItems', jsonString0);
  }

  static Future<Map<String, dynamic>> composeOrder(Address address) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    List<dynamic> cartItemsList = jsonDecode(jsonString);
    List<Map<String, dynamic>> myOrders = cartItemsList.map((item) {
      return {
        "item_variation_id": item["itemVariation_id"],
        "quantity": item["quantity"],
        "location": "My Location",
        "location_id": 0,
        "latitude": "1.2222222222222",
        "longitude": "2.22222222222"
      };
    }).toList();

    Map<String, dynamic> orderData = {
      "total_price": Cart.getToBeDisplayedTotalPrice,
      "orders": myOrders,
    };
    return orderData;
  }

  static clearCart() async {
    cartItemCount = 0;
    cartItems = [];
    updateSharedPreference();
  }

}

