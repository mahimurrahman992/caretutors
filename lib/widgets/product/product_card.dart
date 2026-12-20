import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../models/product.dart';
import '../common/app_network_image.dart';
import '../common/pressable_scale.dart';
import 'discount_tag.dart';
import 'price_row.dart';
import 'rating_tag.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, this.onTap});

  final Product product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(color: AppColors.border(context)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceAlt(context),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Hero(
                        tag: product.heroTag,
                        child: AppNetworkImage(url: product.thumbnail),
                      ),
                    ),
                  ),
                  if (product.hasDiscount)
                    Positioned(top: 8.r, left: 8.r, child: DiscountTag(percent: product.discountPercentage)),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.title(product.title, size: 14, maxLines: 1),
                  SizedBox(height: 3.h),
                  Row(
                    children: [
                      Expanded(child: AppText.caption(product.brandOrCategory, size: 11, maxLines: 1)),
                      SizedBox(width: 6.w),
                      RatingTag(rating: product.rating, size: 11),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  PriceRow(product: product),
                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
