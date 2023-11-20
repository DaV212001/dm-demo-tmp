import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddressCard extends StatelessWidget {
  final Address address;
  final VoidCallback? onTapEdit;
  final VoidCallback? onTapRemove;

  const AddressCard(
      {super.key, required this.address, this.onTapEdit, this.onTapRemove});

  @override
  Widget build(BuildContext context) {
    String header;
    String body;
    if (address.type == Address.TEXT_ADDRESS) {
      String specific =
          address.specificAddress != null ? ", ${address.specificAddress}" : "";
      header = "${address.city}, ${address.country}";
      body = "${address.region}${specific}";
    } else {
      header = "${address.specificAddress}";
      body = "Longitude: " +
          address.latLng!.longitude.toString() +
          "\n" +
          "Latitude: " +
          address.latLng!.latitude.toString(); //Todo localization
    }
    address.specificAddress ??= "";
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: isTablet ? 0.w : 10.w),
      padding: EdgeInsets.only(
          top: isTablet ? 5.w : 10.h,
          right: isTablet ? 5.w : 10.w,
          left: isTablet ? 5.w : 10.w),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.all(Radius.circular(10.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            header,
            style: TextStyle(
                fontSize: isTablet ? 12.sp : 18.sp,
                fontWeight: FontWeight.w600),
          ),
          Visibility(
            visible: body != "",
            child: Text(
              body,
              style: TextStyle(
                  color: theme.colorScheme.secondaryContainer,
                  fontSize: isTablet ? 9.sp : 13.sp),
            ),
          ),
          Visibility(
            visible: address.type == Address.TEXT_ADDRESS &&
                address.specificAddress != "",
            child: Text(
              address.specificAddress!,
              style: TextStyle(
                  color: theme.colorScheme.secondaryContainer,
                  fontSize: isTablet ? 9.sp : 13.sp),
            ),
          ),
          const Divider(),
          buildButtons(context)
        ],
      ),
    );
  }

  Widget buildButtons(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: onTapEdit,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            child: Text(
              "edit".tr(),
              style: TextStyle(
                color: theme.primaryColor,
                fontWeight: FontWeight.normal,
                fontSize: isTablet ? 11.sp : 15.sp,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: onTapRemove,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            child: Text(
              "remove".tr(),
              style: TextStyle(
                  color: theme.colorScheme.error,
                  fontWeight: FontWeight.normal,
                  fontSize: isTablet ? 11.sp : 15.sp),
            ),
          ),
        )
      ],
    );
  }
}
