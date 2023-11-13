import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CachedImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  const CachedImage({super.key, required this.url, required this.fit});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return FastCachedImage(//works with webp
      url: url,
      fit: fit,
      fadeInDuration: const Duration(milliseconds: 250),
      errorBuilder: (context, exception, stacktrace) {
        return Container(
          color: Colors.transparent,
          child: Icon(
            Icons.broken_image_outlined,
            color: theme.unselectedWidgetColor,
            size: 50.sp,
          ),
        );
      },
      loadingBuilder: (context, progress) {
        return Container(
          color: Colors.transparent,
        );
      },
    );
  }
}
