import 'package:e_commerce/models/extra.dart';
import 'package:flutter/material.dart';

class ExtraService {
  Future<List<Extra>> fetchExtras() async {
    final List<Map<String, dynamic>> jsonData = [
      {
        "icon": Icons.insert_drive_file_outlined,
        "title": "Specifications",
        "description": "Brand, Express Delivery, Model",
        "body": """
          - Size : 
          - Brand : 
          - Colors:""",
      },
      {
        "icon": Icons.local_shipping_outlined,
        "title": "Delivery Option",
        "description": "Paid Delivery for BR25",
        "body": "",
      },
      {
        "icon": Icons.shield_outlined,
        "title": "Services",
        "description": "Warranty Available and 7-day returns",
        "body": "",
      },
      {
        "icon": Icons.payment,
        "title": "Payment Option",
        "description": "Credit Card, Mobile Money, Loans, Cash",
        "body": "",
      },
    ];

    // Simulate fetching time (remove this in the real implementation)
    await Future.delayed(const Duration(microseconds: 200));

    final List<Extra> listOfExtras = jsonData.map((extraData) {
      return Extra(
        icon: extraData["icon"],
        title: extraData["title"],
        description: extraData["description"],
        body: extraData["body"],
      );
    }).toList();

    return listOfExtras;
  }
}
