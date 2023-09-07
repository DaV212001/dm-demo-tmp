import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryCircularCard extends StatelessWidget {
  final String image;
  final String title;
  const SubcategoryCircularCard({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  const EdgeInsets.symmetric(vertical: 5, horizontal:10),
      padding:  const EdgeInsets.all( 5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: ScreenUtils.isTablet(context) ? 75 : 50.0, // Set a fixed width for the circular container
            height: ScreenUtils.isTablet(context) ? 75 : 50.0, // Set a fixed height for the circular container
            decoration: BoxDecoration(
              shape: BoxShape.circle, // Make the container circular
              color: Colors.grey[100], // Set the background color to grey
            ),
            child: Image.asset(image),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            textAlign: TextAlign.center,
            style:  TextStyle(
              fontSize: ScreenUtils.isTablet(context) ? 15 : 11,
              color: Colors.grey,
            ),
          )
        ],
      ),
    );
  }
}
