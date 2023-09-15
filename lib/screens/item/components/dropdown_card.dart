import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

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
              padding: EdgeInsets.all( ScreenUtils.isTablet(context) ? 20 : 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    widget.icon,
                    size: ScreenUtils.isTablet(context) ? 45 : 35,
                    color: AppColors.greyDarker,
                  ),
                  SizedBox(width:  ScreenUtils.isTablet(context) ? 20 : 10,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style:  TextStyle(
                            fontSize: ScreenUtils.isTablet(context) ? 24 : 18
                        ),
                      ),
                      SizedBox(height: ScreenUtils.isTablet(context) ? 10 : 5),
                      Text(
                        widget.description,
                        style: TextStyle(
                            fontSize:  ScreenUtils.isTablet(context) ? 20 : 14,
                            color: AppColors.greyDarker
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Icon(
                    _showData
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.greyDarker,
                    size:  ScreenUtils.isTablet(context) ? 25 :  15,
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
                  fontSize: ScreenUtils.isTablet(context) ? 20 : 15
                ),
              )
          )
        ]
    );
  }
}
