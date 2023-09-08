import 'package:e_commerce/components/subcategory_circular_card.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/home/header.dart';
import 'package:e_commerce/screens/subcategory_screen.dart';
import 'package:e_commerce/services/subcategory_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryCarousel extends StatefulWidget {
  const SubcategoryCarousel({
    super.key,
  });

  @override
  State<SubcategoryCarousel> createState() => _SubcategoryCarouselState();
}

class _SubcategoryCarouselState extends State<SubcategoryCarousel> {
  late List<Subcategory> categories = [];

  @override
  void initState() {
    super.initState();
    _fetchDataAndMapToSubcategory();
  }

  Future<void> _fetchDataAndMapToSubcategory() async {
    try {
      final service = SubcategoryService();
      final data = await service.fetchSubcategories();
      setState(() {
        categories = data;
      });
    } catch (error) {
      print('Error: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Header(title: "Categories",showMore: true,),
        Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: ScreenUtils.isTablet(context) ? 275 : 185,
          child: GridView.builder(
            scrollDirection: Axis.horizontal,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: 0.85,
                crossAxisCount: 2, // Number of rows
                crossAxisSpacing: 0,
                mainAxisSpacing: 0),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SubcategoryScreen(subcategory: categories[index]),
                      ));
                },
                child: SubcategoryCircularCard(
                  title: categories[index].name.replaceAll("-", " "),
                  image: categories[index].imageUrl,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
