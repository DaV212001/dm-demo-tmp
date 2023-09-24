import 'package:e_commerce/components/bottom_cost_bar.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/measurement.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/models/variation.dart';
import 'package:e_commerce/screens/item/sections/extra_info.dart';
import 'package:e_commerce/screens/item/sections/image_carousel.dart';
import 'package:e_commerce/screens/item/sections/item_info.dart';
import 'package:e_commerce/screens/item/sections/reviews.dart';
import 'package:e_commerce/screens/item/sections/similar_items_carousel.dart';
import 'package:e_commerce/screens/item/sections/variation_list.dart';
import 'package:e_commerce/services/extra_service.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/services/review_service.dart';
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
  late List<Item> similarItems = [];
  late List<Review> reviews = [];
  late List<Extra> extras = [];
  late List<Variation> variations = [];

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
  Future<void> fetchOtherData() async {
    try {
      final itemService = ItemService();
      final reviewService = ReviewService();
      final extraService = ExtraService();

      final similarItemsData = await itemService.fetchSimilarItems();
      final reviewData = await reviewService.fetchReviews();
      final extraData = await extraService.fetchExtras();
      setState(() {
        similarItems = similarItemsData;
        reviews = reviewData;
        extras = extraData;
      });
    } catch (error) {
      print('Error: $error');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchOtherData();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(hasSearchAndActions: true),
      body: FutureBuilder<Item>(
        future: fetchData(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return buildItemScreenBody(snapshot.data!);
          } else if (snapshot.hasError) {
            return Center(
                child: Text("${snapshot.error}")); //Later make an error widget
          }
          return const Center(
              child: SpinKitCubeGrid(
            color: AppColors.primary,
            size: 100,
          ));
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
              rating: item.rating!,
              noOfRating: item.noOfRating!,
            ),
            ItemImageCarousel(imageList: item.imagesUrl!),
            VariationList(
              itemType: item.itemType!,
              itemVariations: item.itemVariations!,
              onChanged: updateSelectedData,
            ),
            OtherInfo(extras: extras),
            SimilarItemsCarousel(items: similarItems),
            Reviews(
              reviews: reviews,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomCostBar(
        item: item,
        selectedAvailableVariation: selectedAvailableIndex,
      ),
    );
  }
}
