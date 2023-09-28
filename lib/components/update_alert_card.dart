import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class UpdateCard extends StatelessWidget {
  final bool isRequired;
  const UpdateCard({super.key, required this.isRequired});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 450,
      width: 400,
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SvgPicture.asset(
          "assets/images/update.svg",
            height: 200,
          ),
          Text(
            "update_title".tr(),
            textAlign: TextAlign.start,
            style: TextStyle(
              fontSize: 20,
              color: AppColors.primary,
            ),
          ),
          Text(
            "update_body".tr(),
            style: TextStyle(
              fontWeight: FontWeight.normal,
              fontSize: 15,
            ),
            textAlign: TextAlign.center,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                width: double.infinity,
                height: ScreenUtils.isTablet(context) ? 50 : 40,
                child: ElevatedButton(
                  onPressed: () {
                    //Later go to app store or play store
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  child: Text(
                    'update'.tr(),
                    style: TextStyle(
                        color: AppColors.antiFlashWhite,
                        fontWeight: FontWeight.w400,
                        fontSize: ScreenUtils.isTablet(context) ? 20 : 15),
                  ),
                ),
              ),
              Visibility(
                visible: !isRequired,
                child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "update_later".tr(),
                      style: TextStyle(color: AppColors.secondary),
                    )),
              ),
            ],
          )
        ],
      ),
    );
  }
}
