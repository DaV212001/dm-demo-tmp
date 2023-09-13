import 'package:e_commerce/models/variation.dart';
import 'package:e_commerce/utils/app_colors.dart';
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
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                widget.variation.name,
                style: const TextStyle(color: AppColors.grey, fontSize: 14),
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
                  padding: EdgeInsets.all(8.0),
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
