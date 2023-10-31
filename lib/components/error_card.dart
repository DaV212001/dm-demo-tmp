import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/models/error_data.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ErrorCard extends StatelessWidget {
  final String errorType;
  final VoidCallback? refresh;

  const ErrorCard({super.key, this.refresh, required this.errorType});

  @override
  Widget build(BuildContext context) {
    final ErrorData error = ErrorUtil.getErrorType(errorType);
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          error.image,
          width: isTablet ? 250.w : 300.w,
          height: isTablet ? 300.h : 300.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
          child: Text(
            error.title,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: theme.colorScheme.primary,
                fontSize: isTablet ? 18.sp : 20.sp,
                fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
          child: Text(
            error.body,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: theme.unselectedWidgetColor,
                fontSize:isTablet ? 12.sp :  15.sp,
                fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 10.h),
        buildButton(error.buttonText)
      ],
    );
  }

  Widget buildButton(String? text) {
    if (text == null || refresh == null) {
      return SizedBox.shrink();
    }
    return Button(
      text: text,
      press: refresh!,
    );
  }
}
