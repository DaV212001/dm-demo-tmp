import 'package:e_commerce/components/bottom_cost_bar.dart';
import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/pull_to_refresh.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/item/sections/delivery_list.dart';
import 'package:e_commerce/screens/item/sections/image_carousel.dart';
import 'package:e_commerce/screens/item/sections/item_info.dart';
import 'package:e_commerce/screens/item/sections/other_info.dart';
import 'package:e_commerce/screens/item/sections/reviews.dart';
import 'package:e_commerce/screens/item/sections/similar_items_carousel.dart';
import 'package:e_commerce/screens/item/sections/variation_list.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/cart.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
      final itemService = ItemService();
      final itemData = await itemService.fetchItemById(widget.item.id);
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
            if (snapshot.data!.itemVariations!.isEmpty) {
              selectedAvailableIndex = -1;
            }
            return buildItemScreenBody(snapshot.data!);
          },
        ));
  }

  int selectedAvailableIndex = 0;
  int selectedAvailableDeliveryIndex = 0;
  bool variationOutOfStock = false;

  Widget buildItemScreenBody(Item item) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
      body: RefreshWidget(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ItemInfo(
                  title: item.name,
                  description: item.description,
                  rating: item.rating,
                  noOfRating: item.noOfRating!,
                ),
                if (selectedAvailableIndex == -1)
                  Container(
                      width: double.infinity,
                      height: isTablet ? 205.h : 210.h,
                      child: CachedImage(
                        url: widget.item.thumbnailUrl,
                        fit: BoxFit.fill,
                      )),
                if (selectedAvailableIndex != -1)
                  ItemImageCarousel(imageList: item.imagesUrl!),
                if (selectedAvailableIndex != -1)
                  VariationList(
                    itemType: item.itemType!,
                    itemVariations: item.itemVariations!,
                    onChanged: (int newData) {
                      setState(() {
                        selectedAvailableIndex = newData;
                        item.imagesUrl =
                            item.itemVariations?[selectedAvailableIndex].images;
                        variationOutOfStock = item
                                .itemVariations?[selectedAvailableIndex]
                                .quantity ==
                            0;
                        print(item.thumbnailUrl);
                      });
                    },
                  ),
                OtherInfo(extras: item.extras!),
                Reviews(
                  reviews: item.reviews!,
                  itemId: item.id,
                  refresh: () {
                    setState(() {
                      this.item = fetchData();
                    });
                  },
                ),
                DeliveryList(
                  deliveryOptions: item.delivery!,
                  onChanged: (int newData) {
                    setState(() {
                      selectedAvailableDeliveryIndex = newData;
                    });
                  },
                ),
                SimilarItemsCarousel(items: item.similarProducts!),
              ],
            ),
          ),
          onRefresh: () async {
            setState(() {
              this.item = fetchData();
            });
          }),
      bottomNavigationBar: BottomCostBar(
        weight: item.weight!.toDouble(),
        selectedAvailableDeliveryIndex:selectedAvailableDeliveryIndex,
        delivery: item.delivery!,
        price: selectedAvailableIndex == -1
            ? 0
            : item.itemVariations![selectedAvailableIndex].price,
        discountPrice: selectedAvailableIndex == -1
            ? 0
            : item.itemVariations![selectedAvailableIndex].discountPrice,
        buttonLabel: "add_to_cart".tr(),
        deliveryText: "delivery_estimate".tr(args: ["Date"]),
        errorText: variationOutOfStock
            ? "unavailable_message".tr()
            : "unavailable_message_2".tr(),
        showErrorText: variationOutOfStock ||
            selectedAvailableIndex == -1,
        onClick: () {

          print("=========================================delivery==============================================");
          print(item.delivery);
          print("========================================delivery===============================================");

          if(item.delivery!.isNotEmpty){
            Cart.AddToCart(
                selectedAvailableIndex,
                item.id,
                item.itemVariations![selectedAvailableIndex].id,
                item.itemVariations![selectedAvailableIndex].discountPrice,
                item.name,
                widget.item.thumbnailUrl,
                item.description ?? '',
                item.delivery![selectedAvailableDeliveryIndex].deliveryType.name,
                item.delivery![selectedAvailableDeliveryIndex].deliveryType
                    .distancePrice,
                item.delivery![selectedAvailableDeliveryIndex].deliveryType
                    .weightPrice,
                item.delivery![selectedAvailableDeliveryIndex].deliveryType
                    .initialPrice,
                item.weight!.toDouble(),
                item.delivery![selectedAvailableDeliveryIndex].deliveryType.id
            );
          }else{
            Cart.AddToCart(
                selectedAvailableIndex,
                item.id,
                item.itemVariations![selectedAvailableIndex].id,
                item.itemVariations![selectedAvailableIndex].discountPrice,
                item.name,
                widget.item.thumbnailUrl,
                item.description ?? '',
                "",
                1,
                1,
                1,
                item.weight!.toDouble(),
                0
            );
          }

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              duration: Duration(seconds: 1),
              content: Text('added_to_cart'.tr(args: [item.name]),
                  style: isTablet
                      ? AppTheme.snackBarStyleTablet
                      : AppTheme.snackBarStyle),
              // action: SnackBarAction(
              //   label: 'view_cart'.tr(),//Todo localization
              //   textColor: theme.primaryColor,
              //   backgroundColor: theme.cardColor,
              //   onPressed: () {
              //     // Navigate to the cart screen
              //     pushNewScreen(
              //       context,
              //       screen: CartScreen(),
              //       withNavBar: false,
              //       pageTransitionAnimation: PageTransitionAnimation.cupertino,
              //     );
              //   },
              // ),
            ),
          );
        },
      ),
    );
  }
}
