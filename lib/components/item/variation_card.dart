import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class VariationCard extends StatelessWidget {
  final ItemVariation variation;
  final ItemType itemType;
  final bool isSelected;

  const VariationCard(
      {super.key,
      required this.variation,
      required this.isSelected,
      required this.itemType});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          border: Border.all(
            width: 1.0,
            color: AppColors.primary,
          ),
          color: isSelected ? AppColors.primary : AppColors.card,
        ),
        child: ListView.builder(
            itemCount: variation.measurements.length,
            itemBuilder: (context, index) {
              return Text(
                itemType.variationFields[index] +
                    ": " +
                    variation.measurements[index].toString(),
                style: TextStyle(
                    color: isSelected ? AppColors.secondary : AppColors.primary,
                    fontSize: ScreenUtils.isTablet(context) ? 17 : 15),
              );
            }));
  }
}
