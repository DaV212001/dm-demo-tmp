import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DropdownCard extends StatefulWidget {
  final String title;
  final String description;
  final String body;
  final IconData icon;

  const DropdownCard({super.key,
    required this.title,
    required this.description,
    required this.body,
    required this.icon});

  @override
  State<DropdownCard> createState() => _DropdownCardState();
}

class _DropdownCardState extends State<DropdownCard> {
  bool _showData = false;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _showData = !_showData;
              });
            },
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    widget.icon,
                    size: isTablet ? 30.sp : 35.sp,
                    color: theme.unselectedWidgetColor,
                  ),
                  SizedBox(
                    width: isTablet ? 8.sp : 10.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: TextStyle(
                            fontSize: isTablet ? 16.sp : 18.sp),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        widget.description,
                        style: TextStyle(
                            fontSize: isTablet ? 12.sp : 14.sp,
                            color: theme.unselectedWidgetColor),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Icon(
                    _showData
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: theme.unselectedWidgetColor,
                    size: isTablet ? 13.sp : 15.sp,
                  ),
                ],
              ),
            ),
          ),
          Visibility(
              visible: _showData,
              child: Text(
                widget.body,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: isTablet ? 13.sp : 15.sp),
              ))
        ]);
  }
}
