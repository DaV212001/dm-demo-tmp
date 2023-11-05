import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtherInfo extends StatelessWidget {
  final List<Extra> extras;

  const OtherInfo({super.key, required this.extras});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: extras.length,
        itemBuilder: (BuildContext context, int index) {
          return ExpansionTile(
            title: Text(extras[index].title,
                style: TextStyle(fontSize: isTablet ? 16.sp : 18.sp)),
            subtitle: Text(extras[index].description,
                style: TextStyle(
                    fontSize: isTablet ? 12.sp : 14.sp,
                    color: theme.unselectedWidgetColor)),
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                child: Text(extras[index].body,
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: isTablet ? 13.sp : 15.sp,
                        fontWeight: FontWeight.normal)),
              ),
            ],
          );
        });
  }
}
