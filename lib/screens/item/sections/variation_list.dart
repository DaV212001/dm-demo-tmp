import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/models/measurement.dart';
import 'package:e_commerce/screens/item/components/variation_radio_group.dart';
import 'package:flutter/material.dart';

class VariationList extends StatelessWidget {
  final ItemType itemType;
  final List<ItemVariation> itemVariations;

  const VariationList(
      {super.key, required this.itemType, required this.itemVariations});

  @override
  Widget build(BuildContext context) {
    final int maxLength = itemVariations.isEmpty ? 0 : itemVariations[0].measurements.length;
    // Create a list to store unique measurements for each index
    List<List<Measurement>> uniqueMeasurementsLists = List.generate(maxLength, (_) => []);
    // Iterate through itemVariations to collect unique measurements
    for (var itemVariation in itemVariations) {
      for (int i = 0; i < itemVariation.measurements.length; i++) {
        Measurement measurement = itemVariation.measurements[i];
        if (!uniqueMeasurementsLists[i].contains(measurement)) {
          uniqueMeasurementsLists[i].add(measurement);
        }
      }
    }
    List<Measurement> selected = itemVariations[0].measurements;

    return Column(
      children: [
        const Header(title: "Product Variations", showMore: false),
        ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: itemType.variationFields.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: VariationRadioGroup(
                  variationField: itemType.variationFields[index],
                  values: uniqueMeasurementsLists[index],
                  onValueChanged: (selectedValue) {
                     selected[index] = selectedValue!;
                  }
                ),
              );
            }),
      ],
    );
  }
}
