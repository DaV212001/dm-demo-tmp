import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class ItemCard extends StatelessWidget {
  final Item item;

  const ItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Ink(
      child: InkWell(
        onTap: (){
          //LATER: GO TO ITEM PAGE
        },
        child: Container(
          height: 300,
          padding:  const EdgeInsets.symmetric(vertical: 5, horizontal: 7),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          decoration: const BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.all(Radius.circular(10))
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                width: double.infinity,
                height: ScreenUtils.isTablet(context) ? 150 :100,
                child: Image.network(
                  item.imageUrl,
                  fit: BoxFit.fill,
                ),
              ),
              Text(
                item.name,
                textAlign: TextAlign.center,
                style:  TextStyle(
                  fontSize: ScreenUtils.isTablet(context) ? 20 : 13,
                  color: Colors.black,
                ),
              ),
              buildStarRating(item.rating),
              Text(
                "ETB ${item.price.toStringAsFixed(2)}",
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.normal,
                  fontSize: ScreenUtils.isTablet(context) ? 20 : 13
                ),
              ),
              SizedBox(
                width: double.infinity, // Make the Container fill the parent's width
                height: ScreenUtils.isTablet(context) ? 40 : 30,
                child: ElevatedButton(
                  onPressed: () {
                    // Add your button's onPressed behavior here
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  child: Text(
                    'Add to cart',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize:ScreenUtils.isTablet(context) ? 20 : 15
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStarRating(double rating) {
    final roundedRating = rating.round();
    return Row(
      children: List.generate(5, (index) {
        return Container(
          margin: const EdgeInsets.only(right: 2),
          child: Icon(
            Icons.star,
            color: index < roundedRating ? AppColors.star : Colors.grey[600],
            size: 15.0,
          ),
        );
      }),
    );
  }
}
