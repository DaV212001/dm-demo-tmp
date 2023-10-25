import 'dart:convert';

import '../models/faq.dart';

import 'package:http/http.dart' as http;

import '../models/terms_and_conditions.dart';

class LegalDocumentsService{
  Future<List<FAQ>> getFAQ() async {
    print("getFAQ");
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
      print("FAQ ${jsonData['data']}");
      var faqData = jsonData['data'] as List;
      faq = faqData.map((faqData) => FAQ.fromJson(faqData)).toList();
      print("FAQ ${faq}");

      return faq;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }
  Future<List<TermsAndConditions>> getTermsAndConditions() async {
    print("getTermsAndConditions");
    List<TermsAndConditions> tac = [];

    final response = await http.get(
      Uri.parse("https://api.digitalmerkato.co/api/term_and_conditions"),
      headers: {
        "Content-type": "application/json",
      },
    );
    print("status code = ${response.statusCode}");
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      print("TermsAndConditions ${jsonData['data']}");
      var termsAndConditionsData = jsonData['data'] as List;
      tac = termsAndConditionsData.map((faqData) => TermsAndConditions.fromJson(faqData)).toList();
      print("TermsAndConditions ${tac}");

      return tac;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }
}