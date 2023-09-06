import 'package:e_commerce/components/circular_category_card.dart';
import 'package:e_commerce/models/category.dart';
import 'package:flutter/material.dart';

class CategoryCarousel extends StatelessWidget {

  const CategoryCarousel({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    //Later: This will be replaced by fetched data
    List<Category> categories = [
      Category('Electronics', 'assets/images/laptop.png'),
      Category('Fashion', 'assets/images/laptop.png'),
      Category('Books', 'assets/images/laptop.png'),
      Category('Electronics', 'assets/images/laptop.png'),
      Category('Fashion', 'assets/images/laptop.png'),
      Category('Books', 'assets/images/laptop.png'),
      Category('Electronics', 'assets/images/laptop.png'),
      Category('Fashion', 'assets/images/laptop.png')
    ];
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 5),
      child: Column(children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Categories",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
            ),
            GestureDetector(
              onTap: () {
                //Later : add a router link
                // print("tap");
              },
              child: const Text(
                "Show more",
                style: TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 15,
                    color: Colors.red
                ),
              ),
            )
          ],
        ),
        Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: 200,
          child: GridView.builder(
            scrollDirection: Axis.horizontal,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Number of rows
              crossAxisSpacing: 0,
              mainAxisSpacing: 0
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return  CircularCategoryCard(
                title: categories[index].name,
                image: categories[index].imageUrl,
              );
            },
          ),
        )
      ]),
    );
  }
}
