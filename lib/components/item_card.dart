import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/components/star_rating.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/item/item_screen.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../models/cart_items.dart';
import '../services/item_service.dart';

class ItemCard extends StatefulWidget {
  final Item item;

  const ItemCard({
    super.key,
    required this.item,
  });

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {

  late Future<Item> item;
  final itemService = ItemService();
  late Item items;
  bool _isLoading = true;
  Future<Item> fetchData() async {
    print("fetchData");
    try {
      final itemService = ItemService();
      final itemData = await itemService.fetchItemById(widget.item.id);
      items = itemData;
      // print("itemData = $itemData");
      setState(() {
        _isLoading = false;
      });
      return items;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }
  Future<Item> returnThisItemVariation() async {
    try {
      final itemData = await itemService.fetchItemById(widget.item.id);
      items = itemData;
      print("itemData = $itemData");
      print("items = $items");
      return items;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }

  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Ink(
      child: _isLoading ?
          Center(
            child: Image.asset("assets/merkato_gif.gif"),
          )
          :InkWell(
        onTap: () {
          pushNewScreenWithRouteSettings(
            context,
            screen: ItemScreen(item: widget.item),
            withNavBar: false,
            settings: RouteSettings(name: '/item_screen'),
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: AppTheme.allBorderRadius,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                  width: double.infinity,
                  height: ScreenUtils.isTablet(context) ? 120 : 110,
                  child: ClipRRect(
                    borderRadius: AppTheme.topBorderRadius,
                    child: CachedImage(
                      url: widget.item.thumbnailUrl,
                      fit: BoxFit.fill,
                    ),
                  )),
              buildDetails(context, theme)
            ],
          ),
        ),
      )
    );
  }

  Widget buildDetails(BuildContext context, ThemeData theme) {
    bool discounted = widget.item.discountPrice < widget.item.price;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.only(bottom: 5, left: 5, right: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Min Order " + widget.item.minimumOrder.toString(),
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: theme.colorScheme.secondaryContainer),
            ),
            Text(
              widget.item.name,
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.tertiary),
            ),
            StarRating(rating: widget.item.rating),
            Row(
              children: [
                if (discounted)
                  Text(
                    "etb".tr(
                        args: [widget.item.discountPrice.toStringAsFixed(2)]),
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: theme.buttonTheme.colorScheme?.primary),
                  ),
                if (discounted)
                  SizedBox(
                    width: 10,
                  ),
                Text(
                  "etb".tr(args: [widget.item.price.toStringAsFixed(2)]),
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      decoration:
                          discounted ? TextDecoration.lineThrough : null,
                      color: discounted
                          ? theme.colorScheme.secondaryContainer
                          : theme.buttonTheme.colorScheme?.primary),
                ),
              ],
            ),
            SizedBox(
              width: double.infinity,
              height: ScreenUtils.isTablet(context) ? 40 : 30,
              child: ElevatedButton(
                onPressed: () async {
                  print("Add from item card");

                  //
                  // print("Widget item id ${widget.item.id}");
                  // print("Fetched item id ${items.id}");
                  // print("itemVariation ${items.itemVariations![0]}");
                  // print("itemVariation ${items.itemVariations![0].id}");
                  // print(widget.item);
                  // Cart.addOrderItemVariation(items.itemVariations![0].id);

                  Cart.AddToCart(
                    0,
                      widget.item.id,
                      items.itemVariations![0].id,
                      items.itemVariations![0].price,
                    widget.item.name,
                    widget.item.thumbnailUrl,
                    widget.item.description ?? ''
                  );
                  // print("Cart = ${Cart.orderItemVariations}");
                  // Cart.fetchDataInCartScreen();
                  // print(widget.item.itemVariations?[0]);
                  // Cart.addItemVariation(widget.item.itemVariations![0]);
                  // print("Cart = ${Cart.itemVariations}");
                  // Cart.addItem(widget.item);
                  // setState(() {
                  //   Cart.updateItemCount();
                  // });
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: theme.buttonTheme.colorScheme?.primary),
                child: Text(
                  'add_to_cart'.tr(),
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: theme.buttonTheme.colorScheme?.secondary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
