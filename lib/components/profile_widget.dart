import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileWidget extends StatelessWidget {
  final dynamic imagePath;
  final VoidCallback onClicked;
  final bool isFile;
  final bool hasEditButton;

  const ProfileWidget(
      {Key? key,
      required this.imagePath,
      required this.onClicked,
      required this.isFile,
      required this.hasEditButton})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Column(
      children: [
        Center(
          child: Stack(
            children: [
              buildImage(theme.cardColor, context),
              if (hasEditButton && imagePath != null)
                Positioned(
                  bottom: 0,
                  right: 4,
                  child: Ink(
                    child: InkWell(
                        onTap: onClicked,
                        child: buildEditIcon(theme.primaryColor)),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildImage(Color color, BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return ClipOval(
      child: Material(
        color: color,
        child: Ink(
          width: 128.w,
          height: isTablet ? 165.h : 128.h,
          child: InkWell(
              child: isFile
                  ? Image.file(
                      imagePath,
                      fit: BoxFit.cover,
                    )
                  : imagePath != null
                      ? CachedImage(
                          url: imagePath!,
                          fit: BoxFit.cover,
                        )
                      : IconButton(
                          onPressed: onClicked,
                          icon: Icon(
                            CupertinoIcons.camera,
                            size: 50.sp,
                          ))),
        ),
      ),
    );
  }

  Widget buildEditIcon(Color color) => buildCircle(
        color: Colors.white,
        all: 3.r,
        child: buildCircle(
          color: color,
          all: 8.r,
          child: Icon(
            Icons.edit,
            color: Colors.white,
            size: 20.sp,
          ),
        ),
      );

  Widget buildCircle({
    required Widget child,
    required double all,
    required Color color,
  }) =>
      ClipOval(
        child: Container(
          padding: EdgeInsets.all(all),
          color: color,
          child: child,
        ),
      );
}
