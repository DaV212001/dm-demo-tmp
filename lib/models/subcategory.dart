import 'package:flutter/material.dart';

class Subcategory {
  String name;
  String imageUrl;
  IconData icon;

  Subcategory({required this.name, required this.imageUrl, this.icon = Icons.category_outlined});
}