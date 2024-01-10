import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item/delivery_card.dart';
import 'package:e_commerce/models/delivery.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryList extends StatefulWidget {
  final List<Delivery> deliveryOptions;
  final ValueChanged<int> onChanged;

  const DeliveryList(
      {super.key, required this.deliveryOptions, required this.onChanged});

  @override
  State<DeliveryList> createState() => _VariationListState();
}

class _VariationListState extends State<DeliveryList> {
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
    final double desiredItemHeight = 125.h;
    final double childAspectRatio = desiredItemHeight / desiredItemWidth;
    final double mainAxisSpacing = isTablet ? 5 : 0;

    return Visibility(
      visible: widget.deliveryOptions.length == 0,
      child: Center(
        child: Text(""),
      ), //todo localization
      replacement: Column(
        children: [
          Header(title: "delivery_options".tr(), showMore: false),
          SizedBox(
            width: double.infinity,
            height: widget.deliveryOptions.length > 1
                ? desiredItemHeight * 2
                : desiredItemHeight,
            child: GridView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: childAspectRatio,
                  crossAxisCount: widget.deliveryOptions.length > 1 ? 2 : 1,
                  mainAxisSpacing: mainAxisSpacing,
                ),
                itemCount: widget.deliveryOptions.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedButton = index;
                        widget.onChanged(selectedButton);
                      });
                    },
                    child: DeliveryCard(
                      delivery: widget.deliveryOptions[index],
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
