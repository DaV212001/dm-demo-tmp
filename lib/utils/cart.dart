import 'dart:convert';

import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/cart_items.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/payment.dart';
import 'constants.dart';
import 'package:geolocator/geolocator.dart';
class Cart {
  static List<CartItems> cartItems = [];
  static var cartItemCount = 0;

  static CartItems getItemToBeDisplayedAtIndex(int index) {
    return cartItems[index];
  }

  static double get getToBeDisplayedTotalPrice {
    double total = 0.0;
    for (CartItems toDisplay in cartItems) {
      double weight = toDisplay.weight * toDisplay.weightPrice;
      total += (toDisplay.price * toDisplay.quantity) + weight;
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
      String description,
      String deliveryName,
      double distancePrice,
      double weightPrice,
      double initialPrice,
      double weight,
      int delivery_type_id
      ) async {
    CartItems toDisplay = CartItems(
        price: price,
        name: name,
        item_id: item_id,
        itemVariation_id: itemVariation_id,
        selectedItemVariation: selectedItemVariation,
        thumbnail: thumbnail,
        description: description,
        deliveryName: deliveryName,
        distancePrice: distancePrice,
        weightPrice: weightPrice,
        initialPrice: initialPrice,
        weight:weight,
        delivery_type_id:delivery_type_id
    );

    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';

    cartItems = decodeCartItems(jsonString);
    int index = cartItems.indexWhere((itemInCart) =>
        itemInCart.itemVariation_id == toDisplay.itemVariation_id);
    // If the item already exists in the cart, increment its quantity.
    if (index >= 0) {
      cartItems[index].delivery_type_id = toDisplay.delivery_type_id;
      cartItems[index].quantity++;
      cartItems[index].deliveryName = toDisplay.deliveryName;
      cartItems[index].initialPrice = toDisplay.initialPrice;
      cartItems[index].weightPrice = toDisplay.weightPrice;
      cartItems[index].distancePrice = toDisplay.distancePrice;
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

  static updateSharedPreference() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString0 = encodeCartItems(cartItems);
    print("updateSharedPreference $jsonString0");
    await sharedPreferences.setString('cartItems', jsonString0);
  }
  static Future<Map<String, dynamic>> composeOrder(
      Address address, Payment payment) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    List<dynamic> cartItemsList = jsonDecode(jsonString);
    double lat2 = 9.016664170302331;//DIGITAL MERKATO OFFICE LATITUDE
    double lon2 = 38.74439464943214;//DIGITAL MERKATO OFFICE LONGITUDE

    print("Calculating");
    double distanceInMeter =
    await Geolocator.distanceBetween(
        address.latLng!.latitude,
        address.latLng!.longitude,
        lat2,
        lon2);

    print(address.latLng!.latitude);
    print(address.latLng!.longitude);
    print(distanceInMeter);
    double distanceInKiloMeter = distanceInMeter/1000;

    List<Map<String, dynamic>> myOrders = cartItemsList.map((item) {
      return {
        "item_variation_id": item["itemVariation_id"],
        "quantity": item["quantity"],
        "location":
            "${address.country.toString() + address.region.toString() + address.city.toString() + address.specificAddress.toString()}",
        "location_id": address.id,
        "latitude": address.latLng?.latitude ?? "",
        "longitude": address.latLng?.longitude ?? "",
        "delivery_type_id": item['delivery_type_id']
      };
    }).toList();
    Map<String, dynamic> orderData = {
      "total_price": Cart.getToBeDisplayedTotalPrice,
      "bank_id": payment.id,
      "distance": distanceInKiloMeter,
      "orders": myOrders,
    };
    return orderData;
  }

  static List<int> getItemVariationIds(Map<String, dynamic> data) {
    List<int> itemVariationIds = [];
    List<dynamic> orders = data['orders'];

    for (var order in orders) {
      int itemVariationId = order['item_variation_id'];
      itemVariationIds.add(itemVariationId);
    }

    return itemVariationIds;
  }

  static Future<http.Response> checkQuantity(List<int> itemVariationIds) async {
    // TODO check quantityResponse

    print("checking $itemVariationIds");
    String body = itemVariationIds.toString();
    print("Body ==== $body");
    var response = await http.post(
        Uri.parse("${Constants.API}/item_varation_quantity"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(itemVariationIds));
    print(response.body);
    if (response.statusCode == 200) {
      print(
          "Response checkQuantity  == ${response.body} == Response checkQuantity");
      // final jsonData = jsonDecode(response.body);
      // print("jsonData $jsonData");
      // var listOfQuantity = jsonData['data'].cast<int>();
      // print("listOfQuantity $listOfQuantity");
      return response;
    } else {
      throw Exception('Failed to fetch quantity data');
    }
  }

  static List<Map<String, dynamic>> checkQuantities(
      List<int> quantityDatabase, Map<String, dynamic> myOrders) {
    print("quantityDatabase $quantityDatabase");
    print("myOrders $myOrders");
    List<Map<String, dynamic>> excessOrders = [];

    for (int i = 0; i < quantityDatabase.length; i++) {
      int orderQuantity = myOrders['orders'][i]['quantity'];
      int itemVariationId = myOrders['orders'][i]['item_variation_id'];

      String itemName = Cart.cartItems
          .firstWhere((item) => item.itemVariation_id == itemVariationId)
          .name;
      double itemPrice = Cart.cartItems
          .firstWhere((item) => item.itemVariation_id == itemVariationId)
          .price;

      if (orderQuantity < quantityDatabase[i]) {
        print('Order ${i + 1} quantity is less than the specified quantity');
      } else if (orderQuantity > quantityDatabase[i]) {
        print('Order ${i + 1} quantity is greater than the specified quantity');
        excessOrders.add({
          'item_name': itemName,
          'item_price': itemPrice,
          'item_quantity': orderQuantity,
          'quantityInDatabase': quantityDatabase[i],
        });
      } else {
        print('Order ${i + 1} quantity is equal to the specified quantity');
      }
    }

    print("excessOrders $excessOrders");
    return excessOrders;
  }

  static clearCart() async {
    cartItemCount = 0;
    cartItems = [];
    updateSharedPreference();
  }
}
