import 'package:flutter/material.dart';

class CircularCategoryCard extends StatelessWidget {
  final String image;
  final String title;
  const CircularCategoryCard({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 60.0, // Set a fixed width for the circular container
            height: 60.0, // Set a fixed height for the circular container
            decoration: BoxDecoration(
              shape: BoxShape.circle, // Make the container circular
              color: Colors.grey[200], // Set the background color to grey
            ),
            child: Image.asset(image),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey
            ),
          )
        ],
      ),
    );
  }
}
