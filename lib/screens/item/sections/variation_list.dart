import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item/variation_card.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VariationList extends StatefulWidget {
  final ItemType itemType;
  final List<ItemVariation> itemVariations;
  final ValueChanged<int> onChanged;

  const VariationList({super.key,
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
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 185.w : 220.w;
    //Todo remove temp solution for card height
    final double heightForOne = 30.h;
    final double desiredItemHeight = widget.itemVariations.length *
        heightForOne;
    final double childAspectRatio = desiredItemHeight / desiredItemWidth;
    final double mainAxisSpacing = isTablet ? 5 : 0;

    return Visibility(
      visible: widget.itemVariations.length == 0,
      child: Center(child: Text("No item variations"),),//todo localization
      replacement: Column(
        children: [
          Header(title: "product_variation".tr(), showMore: false),
          SizedBox(
            width: double.infinity,
            height: desiredItemHeight * 2,
            child: GridView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: childAspectRatio,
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
      ),
    );
  }
}
