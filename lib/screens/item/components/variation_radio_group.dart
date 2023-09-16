import 'package:e_commerce/models/measurement.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class VariationRadioGroup extends StatefulWidget {
  final String variationField;
  final List<Measurement> values;
  final int sharedSelectedIndex; // Shared selected index
  final ValueChanged<int> onIndexChanged; // Callback when index changes

  const VariationRadioGroup(
      {super.key,
      required this.variationField,
      required this.values,
      required this.sharedSelectedIndex,
      required this.onIndexChanged});

  @override
  State<VariationRadioGroup> createState() => _VariationRadioGroupState();
}

class _VariationRadioGroupState extends State<VariationRadioGroup> {
  Measurement? selectedButton;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Padding(
        padding: EdgeInsets.only(
          bottom: 10,
          left: ScreenUtils.isTablet(context) ? 20 : 10,
          right: ScreenUtils.isTablet(context) ? 20 : 10,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              widget.variationField,
              style: TextStyle(
                  color: AppColors.grey,
                  fontSize: ScreenUtils.isTablet(context) ? 20 : 14),
            ),
          ],
        ),
      ),
      SizedBox(
        height: 40, // Adjust the height as needed
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: List.generate(widget.values.length, (index) {
            final Measurement value = widget.values[index];
            final bool isSelected = index == widget.sharedSelectedIndex;
            return GestureDetector(
              onTap: () {
                widget.onIndexChanged(index); // Notify parent about the index change
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8.0),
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
                child: Center(
                  child: Text(
                    value.toString(),
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.primary,
                      fontSize: ScreenUtils.isTablet(context) ? 17 : 15,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    ]);
  }
}
