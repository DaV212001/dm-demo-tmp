import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item/variation_card.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/utils/screen_utils.dart';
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
  late int selectedButton;

  @override
  void initState() {
    selectedButton = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    final double desiredItemWidth = ScreenUtils.isTablet(context) ? 170 : 200;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 120 : 100;
    final double childAspectRatio = desiredItemHeight / desiredItemWidth;
    final double mainAxisSpacing = ScreenUtils.isTablet(context) ? 5 : 0;

    return Column(
      children: [
        Header(title: "product_variation".tr(), showMore: false),
        SizedBox(
          width: double.infinity,
          height: desiredItemHeight * 2,
          child: GridView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio:  childAspectRatio,
                crossAxisCount: 2,
                mainAxisSpacing: mainAxisSpacing,
              ),
              itemCount: widget.itemVariations.length,
              itemBuilder: (context, index) {
                return GestureDetector(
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
                );
              }),
        )
      ],
    );
  }
}
