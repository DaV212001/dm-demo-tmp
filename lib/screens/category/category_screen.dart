import 'package:flutter/material.dart';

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
                  return InkWell(
                    onTap: (){
                      setState(() {
                        _selectedIndex = i;
                      });
                    },
                    child: Expanded(
                      child: ListView(
                        scrollDirection: Axis.vertical,
                        children: [
                          Text(categories[i].name),
                          Expanded(child: Center(
                            child: Text("Image"),
                          ),)
                        ],
                      ),
                    ),
                  );
                }
            ),
          ),

          Expanded(
            child: GridView.builder(
                itemCount: categories[_selectedIndex]!.subcategories!.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
                itemBuilder: (context, j){
                  return SubcategoryCircularCard(
                    subcategory:Subcategory(
                      name:  categories[_selectedIndex]!.subcategories[j],
                      imageUrl: "",
                    ),
                  );
                }),
          ),

        ],
      ),
    );
  }
}
