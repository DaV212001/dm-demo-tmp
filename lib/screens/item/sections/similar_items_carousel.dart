import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SimilarItemsCarousel extends StatefulWidget {
  const SimilarItemsCarousel({super.key});

  @override
  State<SimilarItemsCarousel> createState() => _SimilarItemsCarouselState();
}

class _SimilarItemsCarouselState extends State<SimilarItemsCarousel> {
  late List<Item> items = [];

  @override
  void initState() {
    super.initState();
    _fetchDataAndMapToItem();
  }

  Future<void> _fetchDataAndMapToItem() async {
    try {
      final service = ItemService();
      final data = await service.fetchItemsWithBestDeals();
      setState(() {
        items = data;
      });
    } catch (error) {
      print('Error: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Header(title: "Similar Products"),
        SizedBox(
          height:ScreenUtils.isTablet(context) ? 275 : 200,
          width: double.infinity,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemExtent: ScreenUtils.isTablet(context) ? 250 : 200,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  child: ItemCard(
                    item: items[index],
                    hasDetails: false,
                  ));
            },
          ),
        )
      ],
    );
  }
}
