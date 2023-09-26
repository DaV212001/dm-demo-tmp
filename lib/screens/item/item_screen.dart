import 'package:e_commerce/components/bottom_cost_bar.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/item/sections/extra_info.dart';
import 'package:e_commerce/screens/item/sections/image_carousel.dart';
import 'package:e_commerce/screens/item/sections/item_info.dart';
import 'package:e_commerce/screens/item/sections/reviews.dart';
import 'package:e_commerce/screens/item/sections/similar_items_carousel.dart';
import 'package:e_commerce/screens/item/sections/variation_list.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class ItemScreen extends StatefulWidget {
  final Item item;

  const ItemScreen({super.key, required this.item});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  late Future<Item> item;

  Future<Item> fetchData() async {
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
            return const Center(
                child: SpinKitCubeGrid(
                  color: AppColors.primary,
                  size: 100,
                ));
          }
          if (snapshot.hasError) {
            return Center(
                child: ErrorCard(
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
    });
  }

  Widget buildItemScreenBody(Item item) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ItemInfo(
              title: item.name,
              description: item.description!,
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
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomCostBar(
        label: "Add to cart",
        item: item,
        selectedAvailableVariation: selectedAvailableIndex,
      ),
    );
  }
}
