import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/vertical_items_list.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../utils/app_colors.dart';

class SubcategoryScreen extends StatefulWidget {
  final Subcategory subcategory;

  const SubcategoryScreen({super.key, required this.subcategory});

  @override
  State<SubcategoryScreen> createState() => _SubcategoryScreenState();
}

class _SubcategoryScreenState extends State<SubcategoryScreen> {
  late Future<List<Item>> items;

  Future<List<Item>> fetchData() async {
    try {
      final service = ItemService();
      final data =
      await service.fetchItemsForSubcategory(widget.subcategory.name);
      return data;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  void initState() {
    super.initState();
    items = fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
          title: widget.subcategory.name,
          hasSearchField: false,
        ),
        body: FutureBuilder<List<Item>>(
          future: items,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                  child: SpinKitCubeGrid(
                    color: AppColors.primary,
                    size: 100,
                  ));
            }
            if (snapshot.hasError) {
              return Center(
                  child: ErrorCard(
                    refresh: () {
                      setState(() {
                        items = fetchData();
                      });
                    },
                  ));
            }
              return VerticalItemsList(
                items: snapshot.data!,
              );
          },
        ));
  }
}
