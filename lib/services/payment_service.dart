import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:e_commerce/utils/constants.dart';

import '../models/payment.dart';
class PaymentService{
  Future<List<Payment>> fetchPayment(String filter) async {
    final response = await http.get(Uri.parse('${Constants.API}/banks${filter}'));
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final data = jsonData['data']['data'] as List<dynamic>;
      print(data);
      return data.map((bank) => Payment.fromJson(bank)).toList();
    } else {
      throw Exception('Failed to load payment data');
    }
  }
}