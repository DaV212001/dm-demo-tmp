import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../models/ads.dart';
import '../../../services/ads_service.dart';
import '../../cart/cart_screen.dart';

class AdsCarousel extends StatefulWidget {
  const AdsCarousel({super.key});

  @override
  State<AdsCarousel> createState() => _AdsCarouselState();
}

class _AdsCarouselState extends State<AdsCarousel> {
  bool? fetched;
  @override
  void initState() {
    fetchImages();;
    super.initState;
  }
  List<PhotosModel> images =  [];

  Future<void> fetchImages() async {
    try {
      final AdsService service = AdsService();
      final data = await service.getApiImage();
      setState(() {
        fetched = true;
        images = data;
      });
    } catch (error) {
      print('Error: $error');
    }
  }
  List imageList = [
    {"id": 1, "image_path": 'assets/images/one.png'},
    {"id": 2, "image_path": 'assets/images/two.png'},
    {"id": 3, "image_path": 'assets/images/three.png'},
    {"id": 4, "image_path": 'assets/images/four.png'},
    {"id": 5, "image_path": 'assets/images/five.png'},
    {"id": 6, "image_path": 'assets/images/six.png'},
  ];

  final CarouselController carouselController = CarouselController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Stack(
        children: [
          InkWell(
            onTap: () {
              print(currentIndex);
            },
            child: CarouselSlider(
              items:  images.map(

                (e) {
                  return Center(
                    child: fetched == false
                        ? const CircularProgressIndicator(
                      color: AppColors.primary,
                    )
                        : Container(
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                image: NetworkImage(e.largeImageURL),
                                fit: BoxFit.cover))),
                  );
                },
              ).toList(),
              carouselController: carouselController,
              options: CarouselOptions(
                scrollPhysics: const BouncingScrollPhysics(),
                autoPlay: true,
                aspectRatio: 2,
                viewportFraction: 1,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentIndex = index;
                  });
                },
              ),
            ),
          ),
          Positioned(
              top: 10,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [

                    Row(
                      children: [
                        IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.notifications_outlined,
                              color: AppColors.primary,
                            )),
                        IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.search,
                              color: AppColors.primary,
                            )),
                      ],
                    )
                  ],
                ),
              )),
          const Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 17),
                child: Text(
                  'Get 40% Off',
                  style: TextStyle(
                      fontSize: 25,
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold),
                ),
              )),
          const Positioned(
              bottom: 80,
              left: 0,
              right: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 17),
                child: Text(
                  'Stay up-to-date and get 40% off your next order today by signing up for our email list.',
                  style: TextStyle(
                      fontSize: 10,
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold),
                ),
              )),
          Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                          border: const Border(
                              right: BorderSide(
                                  color: AppColors.primary, width: 2),
                              left: BorderSide(
                                  color: AppColors.primary, width: 2),
                              bottom: BorderSide(
                                  color: AppColors.primary, width: 2),
                              top: BorderSide(
                                  color: AppColors.primary, width: 2)),
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const CartScreen()));
                          },
                          icon: const Icon(Icons.shopping_cart),
                          color: AppColors.primary,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: imageList.asMap().entries.map((entry) {
                        return GestureDetector(
                          onTap: () =>
                              carouselController.animateToPage(entry.key),
                          child: Container(
                            width: currentIndex == entry.key ? 17 : 7,
                            height: 7.0,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 3.0,
                            ),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: currentIndex == entry.key
                                    ? AppColors.primary
                                    : AppColors.card),
                          ),
                        );
                      }).toList(),
                    )
                  ],
                ),
              ))
        ],
      ),
    ]);
  }
}
