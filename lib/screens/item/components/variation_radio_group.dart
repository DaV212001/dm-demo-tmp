import 'package:e_commerce/models/variation.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class VariationRadioGroup extends StatefulWidget {
  final Variation variation;

  const VariationRadioGroup({super.key, required this.variation});

  @override
  State<VariationRadioGroup> createState() => _VariationRadioGroupState();
}

class _VariationRadioGroupState extends State<VariationRadioGroup> {
  String? selectedButton;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
                widget.variation.name,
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
            children: widget.variation.values.map((value) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedButton = value;
                  });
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
                    color: value == selectedButton
                        ? AppColors.primary
                        : AppColors.card,
                  ),
                  child: Center(
                    child: Text(
                      value,
                      style: TextStyle(
                        color: value == selectedButton
                            ? Colors.white
                            : AppColors.primary,
                        fontSize: ScreenUtils.isTablet(context) ? 17 : 15
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
