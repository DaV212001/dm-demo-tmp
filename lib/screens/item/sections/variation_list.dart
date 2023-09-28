import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/models/measurement.dart';
import 'package:e_commerce/screens/item/components/variation_radio_group.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class VariationList extends StatefulWidget {
  final ItemType itemType;
  final List<ItemVariation> itemVariations;
  final ValueChanged<int> onChanged;

  const VariationList(
      {super.key,
      required this.itemType,
      required this.itemVariations,
      required this.onChanged});

  @override
  State<VariationList> createState() => _VariationListState();
}

class _VariationListState extends State<VariationList> {
  late List<List<Measurement>> uniqueMeasurementsLists;
  List<Measurement> selectedMeasurements = [];

  @override
  void initState() {
    super.initState();
    final int maxLength = widget.itemType.variationFields.length;
    uniqueMeasurementsLists = List.generate(maxLength, (_) => []);

    for (var itemVariation in widget.itemVariations) {
      for (int i = 0; i < itemVariation.measurements.length; i++) {
        Measurement measurement = itemVariation.measurements[i];
        if (!uniqueMeasurementsLists[i].contains(measurement)) {
          uniqueMeasurementsLists[i].add(measurement);
        }
      }
    }
    selectedMeasurements.addAll(widget.itemVariations[0].measurements);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Header(title: "product_variation".tr(), showMore: false),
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
                  onChanged: (Measurement measurement) {
                    selectedMeasurements[index] = measurement;
                    widget.onChanged(getSelectedIndex());
                  },
                ),
              );
            }),
      ],
    );
  }

  int getSelectedIndex() {
    int selectedAvailableIndex = -1;
    for (int i = 0; i < widget.itemVariations.length; i++) {
      if (haveEqualMeasurements(
          widget.itemVariations[i].measurements, selectedMeasurements)) {
        selectedAvailableIndex = i;
        break;
      }
    }
    return selectedAvailableIndex;
  }

  bool haveEqualMeasurements(List<Measurement> list1, List<Measurement> list2) {
    for (int i = 0; i < list1.length; i++) {
      if (list1[i] != list2[i]) {
        return false;
      }
    }
    return true;
  }
}
