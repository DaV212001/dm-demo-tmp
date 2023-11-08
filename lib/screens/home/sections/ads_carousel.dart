import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce/components/home/ad_carousel_component.dart';
import 'package:e_commerce/models/ads.dart';
import 'package:e_commerce/screens/checkout/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../services/ads_service.dart';

class AdsCarousel extends StatefulWidget {
  List<Promotions> promotions;
  AdsCarousel({super.key, required this.promotions});

  @override
  State<AdsCarousel> createState() => _AdsCarouselState();
}

class _AdsCarouselState extends State<AdsCarousel> {
  bool isLoading = true;
  @override
  void initState() {
    check();
    super.initState;
  }
  List carouselItems = [];
  List imageList = [
    {"id": 1, "image_path": 'assets/images/MERKATO_WEB_09.jpg'},
    {"id": 2, "image_path": 'assets/images/MERKATO_WEB_10.jpg'},
    {"id": 3, "image_path": 'assets/images/MERKATO_WEB_11.jpg'}
  ];
void check()async{
    if(widget.promotions != [] && widget.promotions != null){
      print("Check true");
      carouselItems = widget.promotions;
      setState(() {
        isLoading = false;
      });
    }else{
      print("Check false");
      carouselItems = imageList;
      setState(() {
        isLoading = false;
      });
    }
}



  final CarouselController carouselController = CarouselController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Column(children: [
        if(isLoading)
          Center(
            child: Image.asset("assets/merkato_gif.gif"),
          )
      else
          Stack(
            children: [
              InkWell(
                onTap: () {
                  print(currentIndex);
                },
                child: CarouselSlider(
                  items: carouselItems.map((promotion) {
                    return Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(promotion.image),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: AdCarouselComponent(
                        // label: promotion.product.name.toString(),
                        // description: promotion.product.description.toString(),
                        // icon: IconButton(
                        //   onPressed: () {
                        //     Navigator.push(
                        //       context,
                        //       MaterialPageRoute(builder: (context) => const CartScreen()),
                        //     );
                        //   },
                        //   icon: const Icon(Icons.shopping_cart),
                        //   color: theme.colorScheme.primary,
                        // ),
                      ),
                    );
                  }).toList(),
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
                  bottom: 10.h,
                  right: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 17.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: carouselItems.asMap().entries.map((entry) {
                            return GestureDetector(
                              onTap: () =>
                                  carouselController.animateToPage(entry.key),
                              child: Container(
                                width: currentIndex == entry.key ? 17.w : 7.w,
                                height: 7.h,
                                margin: EdgeInsets.symmetric(
                                  horizontal: 3.0.w,
                                ),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.r),
                                    color: currentIndex == entry.key
                                        ? theme.colorScheme.inversePrimary
                                        : theme.cardColor),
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

