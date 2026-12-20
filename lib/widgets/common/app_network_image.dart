import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import 'shimmer_box.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({super.key, required this.url, this.placeholderUrl, this.fit = BoxFit.contain});

  final String url;
  final String? placeholderUrl;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      fadeInDuration: const Duration(milliseconds: 300),
      placeholder: (context, url) {
        if (placeholderUrl == null) return const ShimmerBox(radius: 0);
        return CachedNetworkImage(imageUrl: placeholderUrl!, fit: fit);
      },
      errorWidget: (context, url, error) => Center(
        child: Icon(Icons.image_not_supported_outlined, size: 28.sp, color: AppColors.muted(context)),
      ),
    );
  }
}
