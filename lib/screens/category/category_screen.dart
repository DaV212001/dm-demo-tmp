import 'dart:async';

import 'package:flutter/material.dart';

import '../../components/card.dart';
import '../../components/subcategory_circular_card.dart';
import '../../models/category.dart';
import '../../models/subcategory.dart';
import '../../services/category_service.dart';
import '../../utils/screen_utils.dart';
class CategoryScreen extends StatefulWidget {

  final Category? category;
  CategoryScreen({super.key, this.category});


  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  List<Category> categories =  [];

  @override
  void initState() {
    super.initState();
    _fetchDataAndMapToCategory();
  }

  Future<void> _fetchDataAndMapToCategory() async {
    try {
      final CategoryService service = CategoryService();
      final data = await service.fetchCategories();
      setState(() {
        categories = data;
      });
    } catch (error) {
      print('Error: $error');
    }
  }

  int _selectedIndex=0;
  var tapped = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [

          SizedBox(
            width: 150,
            height: double.infinity,
            child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: categories.length,
                itemExtent: ScreenUtils.isTablet(context) ? 210 :200,
                itemBuilder: (BuildContext context, i) {
                  return CardCity(
                      title: categories[i].name,
                      imageTitle: "assets/images/laptop.png",
                      onTap: (){
                        setState(() {
                          _selectedIndex = i;
                          tapped = true;
                        });
                      },
                  );
                }
            ),
          ),

        Container(
          child: tapped == true? Expanded(
            child: GridView.builder(
                itemCount: categories[_selectedIndex]!.subcategories!.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
                itemBuilder: (context, j){
                  return SubcategoryCircularCard(
                    subcategory:Subcategory(
                        name:  categories[_selectedIndex]!.subcategories![j],
                        imageUrl: "",
                        icon: Icons.image
                    ),
                  );
                }),
          ): SizedBox()
        )

        ],
      ),
    );
  }
}
/*
* GestureDetector(
                    onTap: (){
                      setState(() {
                        _selectedIndex = i;
                      });
                    },
                    child: Text("${categories[i].name}"),

                  );
* */