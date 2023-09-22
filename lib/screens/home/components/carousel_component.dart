import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../cart/cart_screen.dart';
class AdComponent extends StatefulWidget {
  String label;
  String description;

  AdComponent({super.key, required this.label, required this.description});

  @override
  State<AdComponent> createState() => _AdComponentState();
}

class _AdComponentState extends State<AdComponent> {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
            padding: EdgeInsets.only(left: 17, bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  widget.label,
                  style: const TextStyle(
                      fontSize: 25,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  widget.description,
                  style: const TextStyle(
                      fontSize: 10,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      border: const Border(
                          right: BorderSide(
                              color: AppColors.primary,
                              width: 2),
                          left: BorderSide(
                              color: AppColors.primary,
                              width: 2),
                          bottom: BorderSide(
                              color: AppColors.primary,
                              width: 2),
                          top: BorderSide(
                              color: AppColors.primary,
                              width: 2)),
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    CartScreen()));
                      },
                      icon: const Icon(Icons.shopping_cart),
                      color: AppColors.primary,
                    ))
              ],
            ))
      ],
    );
  }
}
