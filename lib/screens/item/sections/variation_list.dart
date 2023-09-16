import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/models/measurement.dart';
import 'package:e_commerce/screens/item/components/variation_radio_group.dart';
import 'package:flutter/material.dart';

class VariationList extends StatefulWidget {
  final ItemType itemType;
  final List<ItemVariation> itemVariations;

  const VariationList(
      {super.key, required this.itemType, required this.itemVariations});

  @override
  State<VariationList> createState() => _VariationListState();
}

class _VariationListState extends State<VariationList> {
  late List<List<Measurement>> uniqueMeasurementsLists;
  late int sharedSelectedIndex; // Shared index among radio groups

  @override
  void initState() {
    super.initState();
    // Initialize unique measurements lists
    final int maxLength =
    widget.itemVariations.isEmpty ? 0 : widget.itemVariations[0].measurements.length;
    uniqueMeasurementsLists = List.generate(maxLength, (_) => []);

    for (var itemVariation in widget.itemVariations) {
      for (int i = 0; i < itemVariation.measurements.length; i++) {
        Measurement measurement = itemVariation.measurements[i];
        // if (!uniqueMeasurementsLists[i].contains(measurement)) {
          uniqueMeasurementsLists[i].add(measurement);
        // }
      }
    }

    sharedSelectedIndex = 0; // Initialize shared index
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Header(title: "Product Variations", showMore: false),
        ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.itemType.variationFields.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: VariationRadioGroup(
                  variationField: widget.itemType.variationFields[index],
                  values: uniqueMeasurementsLists[index],
                  sharedSelectedIndex: sharedSelectedIndex, // Pass shared index
                  onIndexChanged: (int newIndex) {
                    setState(() {
                      sharedSelectedIndex = newIndex; // Update shared index
                    });
                  },
                ),
              );
            }),
      ],
    );
  }
}
