
import 'package:flutter/material.dart';

class CardCity extends StatelessWidget {
  final String imageTitle;
  final String title;
  final VoidCallback onTap;

  CardCity({Key? key,required this.title,required this.imageTitle,required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150.0,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          splashColor: Colors.red,
          child: Column(
            children:[
              Expanded(child: Image.asset(imageTitle)),
              Text(
                title
            ),

            ]
          ),
        ),
      ),
    );
  }
}