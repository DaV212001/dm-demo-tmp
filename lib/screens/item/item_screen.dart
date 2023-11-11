import 'package:e_commerce/components/bottom_cost_bar.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/checkout/cart_screen.dart';
import 'package:e_commerce/screens/item/sections/extra_info.dart';
import 'package:e_commerce/screens/item/sections/image_carousel.dart';
import 'package:e_commerce/screens/item/sections/item_info.dart';
import 'package:e_commerce/screens/item/sections/reviews.dart';
import 'package:e_commerce/screens/item/sections/similar_items_carousel.dart';
import 'package:e_commerce/screens/item/sections/variation_list.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../models/cart_items.dart';

class ItemScreen extends StatefulWidget {
  final Item item;

  const ItemScreen({super.key, required this.item});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  late Future<Item> item;

  Future<Item> fetchData() async {
    print("fetchData");
    try {
      print("here");
      final itemService = ItemService();
      final itemData = await itemService.fetchItemById(widget.item.id);
      print("itemData = $itemData");
      return itemData;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  void initState() {
    super.initState();
    item = fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(),
      body: FutureBuilder<Item>(
        future: item,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Loading();
          }
          if (snapshot.hasError) {
            return Center(
                child: ErrorCard(
              errorType: snapshot.error.toString(),
              refresh: () {
                setState(() {
                  item = fetchData();
                });
              },
            ));
          }
          return buildItemScreenBody(snapshot.data!);
        },
      ),
    );
  }

  int selectedAvailableIndex = 0;

  void updateSelectedData(int newData) {
    setState(() {
      selectedAvailableIndex = newData;
      widget.item.imagesUrl =
          widget.item.itemVariations?[selectedAvailableIndex].images;
    });
  }

  Widget buildItemScreenBody(Item item) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ItemInfo(
              title: item.name,
              description: item.description,
              rating: item.rating,
              noOfRating: item.noOfRating!,
            ),
            ItemImageCarousel(imageList: item.imagesUrl!),
            VariationList(
              itemType: item.itemType!,
              itemVariations: item.itemVariations!,
              onChanged: updateSelectedData,
            ),
            OtherInfo(extras: item.extras!),
            SimilarItemsCarousel(items: item.similarProducts!),
            Reviews(
              reviews: item.reviews!,
              itemId: item.id,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomCostBar(
        price: item.itemVariations![selectedAvailableIndex].price,
        discountPrice: item.itemVariations![selectedAvailableIndex].discountPrice,
        buttonLabel: "add_to_cart".tr(),
        deliveryText: "delivery_estimate".tr(args: ["Date"]),
        errorText: "unavailable_message".tr(),
        showErrorText: selectedAvailableIndex == -1,
        onClick: () {
          print("Add from item screen");
          Cart.AddToCart(
            selectedAvailableIndex,
            item.id,
            item.itemVariations![selectedAvailableIndex].id,
            item.itemVariations![selectedAvailableIndex].discountPrice,
            item.name,
            item.thumbnailUrl,
            item.description ?? ''
          );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('added_to_cart'.tr()),
                backgroundColor: theme.cardColor,
                action: SnackBarAction(
                  label: 'View Cart',
                  textColor: Colors.white,
                  onPressed: () {
                    // Navigate to the cart screen
                    pushNewScreen(
                      context,
                      screen: CartScreen(),
                      withNavBar: false,
                      pageTransitionAnimation: PageTransitionAnimation.cupertino,
                    );
                  },
                ),
              ),
            );

        },
      ),
    );
  }
}
