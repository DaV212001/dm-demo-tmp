import 'dart:convert';

import 'package:e_commerce/models/footer_data.dart';
import 'package:e_commerce/utils/filled_data.dart';

import '../models/faq.dart';

import 'package:http/http.dart' as http;

import '../models/privacy_policy.dart';
import '../models/terms_and_conditions.dart';
import '../utils/error_util.dart';

class LegalDocumentsService{
  Future<List<FAQ>> getFAQ() async {
    List<FAQ> faq = [];

    final response = await http.get(
      Uri.parse("https://api.digitalmerkato.co/api/faq"),
      headers: {
        "Content-type": "application/json",
      },
    );
    print("status code = ${response.statusCode}");
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      var faqData = jsonData['data'] as List;
      faq = faqData.map((faqData) => FAQ.fromJson(faqData)).toList();

      return faq;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<TermsAndConditions> getTermsAndConditions() async {
    try {
      await ErrorUtil.checkConnection();
      final response = await http.get(Uri.parse(
          'https://api.digitalmerkato.co/api/term_and_conditions'),
        headers: {
          "Content-type": "application/json",
        },);
      if (response.statusCode == 200) {
        dynamic jsonData = json.decode(response.body);
        final TermsAndConditions termsAndConditions = TermsAndConditions.fromJson(jsonData);
        return termsAndConditions;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }
  Future<PrivacyPolicy> getPrivacyPolicy() async {
    try {
      await ErrorUtil.checkConnection();
      final response = await http.get(Uri.parse(
          'https://api.digitalmerkato.co/api/privacy_policy'),
        headers: {
          "Content-type": "application/json",
        },);
      if (response.statusCode == 200) {
        dynamic jsonData = json.decode(response.body);
        final PrivacyPolicy privacyData = PrivacyPolicy.fromJson(jsonData);
        return privacyData;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<FooterData> getFooterData() async { //Later edit when api comes
    try {
      await ErrorUtil.checkConnection();
      final response = await http.get(Uri.parse(
          'https://api.digitalmerkato.co/api/privacy_policy'),
        headers: {
          "Content-type": "application/json",
        },);
      if (response.statusCode == 200) {
        dynamic jsonData = FilledData.footerData;
        final FooterData footerData = FooterData.fromJson(jsonData);
        return footerData;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }
}