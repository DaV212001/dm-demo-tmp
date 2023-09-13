import 'package:e_commerce/models/variation.dart';
import 'package:e_commerce/screens/item/variation_radio_group.dart';
import 'package:flutter/material.dart';

class VariationList extends StatelessWidget {
  final List<Variation> variations;

  const VariationList({super.key, required this.variations});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: variations.length,
        itemBuilder: (BuildContext context, int index) {
          return VariationRadioGroup(
            variation: variations[index],
          );
        });
  }
}
