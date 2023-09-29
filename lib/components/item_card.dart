import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/components/star_rating.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/item/item_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ItemCard extends StatefulWidget {
  final Item item;
  final bool hasDetails;

  const ItemCard({
    super.key,
    required this.item,
    this.hasDetails = true,
  });

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  @override
  Widget build(BuildContext context) {
    return Ink(
      child: InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ItemScreen(item: widget.item),
              ));
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          margin: EdgeInsets.symmetric(
              vertical: 5, horizontal: ScreenUtils.isTablet(context) ? 10 : 5),
          decoration: const BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.all(Radius.circular(10))),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                width: double.infinity,
                height: ScreenUtils.isTablet(context) ? 120 : 100,
                child: CachedImage(
                  url: widget.item.thumbnailUrl,
                  fit: BoxFit.fill,
                )
              ),
              Visibility(
                  visible: !widget.hasDetails && widget.item.name.length < 20,
                  child: const SizedBox(
                    height: 20,
                  )),
              Text(
                widget.item.name,
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontSize: ScreenUtils.isTablet(context) ? 20 : 13,
                  color: AppColors.text,
                ),
              ),
              Visibility(
                visible: widget.hasDetails,
                child: StarRating(rating: widget.item.rating),
              ),
              Visibility(
                visible: widget.hasDetails,
                child: Text(
                  "etb".tr(args: [widget.item.price.toStringAsFixed(2)]),
                  style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.normal,
                      fontSize: ScreenUtils.isTablet(context) ? 20 : 13),
                ),
              ),
              Visibility(
                visible: widget.hasDetails,
                child: SizedBox(
                  width: double.infinity,
                  height: ScreenUtils.isTablet(context) ? 40 : 30,
                  child: ElevatedButton(
                    onPressed: () {
                      Cart.addItem(widget.item);
                      setState(() {
                        Cart.updateItemCount();
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                    ),
                    child: Text(
                      'add_to_cart'.tr(),
                      style: TextStyle(
                          color: AppColors.antiFlashWhite,
                          fontWeight: FontWeight.w400,
                          fontSize: ScreenUtils.isTablet(context) ? 20 : 15),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
