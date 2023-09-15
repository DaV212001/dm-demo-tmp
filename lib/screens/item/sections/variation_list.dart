import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/models/variation.dart';
import 'package:e_commerce/screens/item/components/variation_radio_group.dart';
import 'package:flutter/material.dart';

class VariationList extends StatelessWidget {
  final List<Variation> variations;

  const VariationList({super.key, required this.variations});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Header(title: "Product Variations",showMore: false),
        ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: variations.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: VariationRadioGroup(
                  variation: variations[index],
                ),
              );
            }),
      ],
    );
  }
}
