import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../models/product.dart';
import '../common/app_network_image.dart';

class ProductImageGallery extends StatefulWidget {
  const ProductImageGallery({super.key, required this.product, required this.height});

  final Product product;
  final double height;

  @override
  State<ProductImageGallery> createState() => _ProductImageGalleryState();
}

class _ProductImageGalleryState extends State<ProductImageGallery> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final images = widget.product.gallery;
    final topSpace = MediaQuery.paddingOf(context).top + kToolbarHeight;

    return Container(
      height: widget.height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surfaceAlt(context),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(36.r)),
      ),
      child: Stack(
        children: [
          PageView.builder(
            itemCount: images.length,
            physics: const BouncingScrollPhysics(),
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemBuilder: (context, index) {
              final image = AppNetworkImage(
                url: images[index],
                placeholderUrl: index == 0 ? widget.product.thumbnail : null,
              );
              return Padding(
                padding: EdgeInsets.fromLTRB(36.w, topSpace, 36.w, 44.h),
                child: index == 0 ? Hero(tag: widget.product.heroTag, child: image) : image,
              );
            },
          ),
          if (images.length > 1)
            Positioned(
              left: 0,
              right: 0,
              bottom: 20.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(images.length, (index) {
                  final isActive = index == _currentIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    width: isActive ? 22.w : 7.w,
                    height: 7.w,
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.text(context) : AppColors.muted(context).withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}
