import 'package:e_commerce/components/subcategory_circular_card.dart';
import 'package:e_commerce/models/subcategory.dart';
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
  final List<Subcategory> categories = List.generate(
    16,
        (index) => Subcategory(name: "Category ${index + 1}", imageUrl: "assets/images/laptop.png"),
  );

  @override
  Widget build(BuildContext context) {

    return Container(
      margin:  EdgeInsets.symmetric(vertical: 20, horizontal:  ScreenUtils.isTablet(context) ? 20 : 10),
      child: Column(children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Categories",
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: ScreenUtils.isTablet(context) ? 23 : 15),
            ),
            GestureDetector(
              onTap: () {
                //Later : add a router link
                // print("tap");
              },
              child: Text(
                "Show more",
                style: TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: ScreenUtils.isTablet(context) ? 20 : 12,
                    color: Colors.red
                ),
              ),
            )
          ],
        ),
        Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: ScreenUtils.isTablet(context) ? 250 : 175,
          child: GridView.builder(
            scrollDirection: Axis.horizontal,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Number of rows
              crossAxisSpacing: 0,
              mainAxisSpacing: 0
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return  SubcategoryCircularCard(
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
