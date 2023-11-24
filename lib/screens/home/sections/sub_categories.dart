import 'package:e_commerce/components/main_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/category/subcategory_circular_card.dart';
import '../../../components/error_card.dart';
import '../../../models/subcategory.dart';
import '../../../utils/screen_utils.dart';

class SubCategories extends StatelessWidget {
  String categoryName;
  List<Subcategory> subCategories;
  SubCategories({super.key, required this.subCategories, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 165.w : 200.w;
    final double desiredItemHeight = isTablet ? 230.h : 260.h;
    final double childAspectRatio = desiredItemHeight / desiredItemWidth;
    return Scaffold(
        appBar: const MainAppBar(
          hasBackButton: true,
          hasCartIcon: false,

        ),
      body: Visibility(
        visible: subCategories.length == 0,
        child: Center(
          child: ErrorCard(
              errorType: "empty_list")
        ),
        replacement: GridView.builder(
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio:  childAspectRatio,// increasing will make it thinner while decreasing will make it wider
                crossAxisCount: 2,
                mainAxisSpacing: isTablet ? 15.h : 10.h,
                crossAxisSpacing: isTablet ? 15.w : 10.w
            ),
            itemCount: subCategories.length,
            itemBuilder: (context, index) {
              return SubcategoryCircularCard(
                  subcategory: subCategories[index]);
            }),
      )
    );
  }
}
