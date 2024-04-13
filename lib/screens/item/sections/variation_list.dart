import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item/variation_card.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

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
  late int selectedButton;

  @override
  void initState() {
    selectedButton = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.itemVariations.length == 0,
      child: Center(
        child: Text("🚫No item variations"),
      ), //todo localization
      replacement: Column(
        children: [
          Header(title: "product_variation".tr(), showMore: false),
          for (int index = 0; index < widget.itemVariations.length; index++)
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedButton = index;
                  widget.onChanged(selectedButton);
                });
              },
              child: VariationCard(
                variation: widget.itemVariations[index],
                itemType: widget.itemType,
                isSelected: selectedButton == index,
              ),
            )
        ],
      ),
    );
  }
}
