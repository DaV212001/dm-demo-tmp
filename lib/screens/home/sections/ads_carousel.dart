import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce/components/home/ad_carousel_component.dart';
import 'package:e_commerce/models/ads.dart';
import 'package:e_commerce/screens/checkout/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/cached_image.dart';
import '../../../services/ads_service.dart';

class AdsCarousel extends StatefulWidget {
  List<Promotions> promotions;
  AdsCarousel({super.key, required this.promotions});

  @override
  State<AdsCarousel> createState() => _AdsCarouselState();
}

class _AdsCarouselState extends State<AdsCarousel> {
  @override
  void initState() {
    super.initState;
  }
  final CarouselController carouselController = CarouselController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Column(children: [
          Stack(
            children: [
              CarouselSlider(
                items: widget.promotions.map((promotion) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        child: CachedImage(
                          url: promotion.image,
                          fit: BoxFit.contain,
                        ),
                      );
                    },
                  );
                }).toList(),
                carouselController: carouselController,
                options: CarouselOptions(
                  scrollPhysics: const BouncingScrollPhysics(),
                  autoPlay: true,
                  aspectRatio: 2.5, // TODO Modify this to increase or decrease the height of the promotion carousel
                  viewportFraction: 1,
                  onPageChanged: (index, reason) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                ),
              ),
              Positioned(
                  bottom: 0,
                  right: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 17.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children:
                          widget.promotions.asMap().entries.map((entry) {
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
                                        : theme.colorScheme.primary),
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

