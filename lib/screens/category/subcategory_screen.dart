import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryScreen extends StatefulWidget {
  final Subcategory subcategory;

  const SubcategoryScreen({super.key, required this.subcategory});

  @override
  State<SubcategoryScreen> createState() => _SubcategoryScreenState();
}

class _SubcategoryScreenState extends State<SubcategoryScreen> {
  late List<Item> items = [];

  @override
  void initState() {
    super.initState();
    _fetchDataAndMapToItem();
  }

  Future<void> _fetchDataAndMapToItem() async {
    try {
      final service = ItemService();
      final data = await service.fetchItemsForSubcategory(widget.subcategory.name);
      setState(() {
        items = data;
      });
    } catch (error) {
      print('Error: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final double desiredItemWidth = ScreenUtils.isTablet(context) ? 250 : 150;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 300: 200;
    final double screenWidth = ScreenUtils.width(context);

    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.black, // Change the color to your desired color
        ),
        title: Text(
          widget.subcategory.name,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.normal
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: childAspectRatio,
          mainAxisSpacing: ScreenUtils.isTablet(context) ? 5 : 0,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ItemCard(item: items[index]);
        },
      ),
    );
  }
}
