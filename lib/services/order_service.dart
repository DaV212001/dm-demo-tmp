
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/cart.dart';
import 'authorization_service.dart';

class OrderService{

  //https://api.digitalmerkato.co/api/create_order

  Future<http.Response> sendOrder(List<OrderItemVariation> order) async {
    print("Encode");
    print(order);

    final requestBody = jsonEncode(order);
    print("requestBody = $requestBody");
    print("Encoded");

    final access_token = await AuthService.getAuthorizationToken();


    var response = await http.post(
        // Uri.https("api.digitalmerkato.co", "/api/create_order"),
      Uri.parse("https://api.digitalmerkato.co/api/create_order"),
        headers: {
          "Content-type": "application/json",
          'Authorization': 'Bearer $access_token',
        },
        body: requestBody
    );
    print("Response Body  == ${response.body} == Response Body");
    return response;
  }
}