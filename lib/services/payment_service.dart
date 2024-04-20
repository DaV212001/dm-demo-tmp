import 'dart:convert';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:http/http.dart' as http;
import 'package:e_commerce/utils/constants.dart';

import '../models/payment.dart';

class PaymentService {
  Future<List<Payment>> fetchPayment(String filter) async {
    final response =
        await http.get(Uri.parse('${Constants.API}/banks${filter}'));
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final data = jsonData['data']['data'] as List<dynamic>;
      return data.map((bank) => Payment.fromJson(bank)).toList();
    } else {
      throw Exception('Failed to load payment data');
    }
  }
  Future<List<Payment>> fetchBanksOnly() async {
    final response =
        await http.get(Uri.parse('${Constants.API}/banks_only'));
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final data = jsonData['data']['data'] as List<dynamic>;
      return data.map((bank) => Payment.fromJson(bank)).toList();
    } else {
      throw Exception('Failed to load payment data');
    }
  }

  Future<http.Response> verify(
      String bankReference, String bankId, String reference) async {

    try {
      await ErrorUtil.checkConnection();
      final Uri url = Uri.parse(
          '${Constants.API}/verify_payment');
      final access_token = await AuthService.getAuthorizationToken();
      final body = {
        "bank_reference_number": bankReference,
        "bank_id": bankId,
        "reference_number": reference
      };
      final response = await http.post(url, headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $access_token'
      }, body: json.encode(body));
      return response;
    } catch (error) {
      rethrow;
    }
  }
}
