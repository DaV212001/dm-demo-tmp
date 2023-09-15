import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import '../../../components/item_card.dart';
import '../../../components/header.dart';

class BestDeals extends StatefulWidget {
  const BestDeals({super.key});

  @override
  State<BestDeals> createState() => _BestDealsState();
}

class _BestDealsState extends State<BestDeals> {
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
        const Header(title: "Best Deals",showMore: true,),
        GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.9 ,
              crossAxisCount: ScreenUtils.isTablet(context) ? 3 : 2,
              mainAxisSpacing: ScreenUtils.isTablet(context) ? 5 : 0,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return ItemCard(item: items[index], hasButton: false);
            }),
      ],
    );
  }
}
