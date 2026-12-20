import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../common/shimmer_box.dart';
import 'product_sliver_grid.dart';

class ProductGridShimmer extends StatelessWidget {
  const ProductGridShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: ProductSliverGrid.gridDelegate,
      itemCount: itemCount,
      itemBuilder: (context, index) => Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(color: AppColors.border(context)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(child: ShimmerBox(radius: 16)),
            SizedBox(height: 12.h),
            ShimmerBox(height: 14.h, width: 110.w, radius: 6),
            SizedBox(height: 8.h),
            ShimmerBox(height: 10.h, width: 70.w, radius: 6),
            SizedBox(height: 10.h),
            ShimmerBox(height: 18.h, width: 60.w, radius: 6),
            SizedBox(height: 6.h),
          ],
        ),
      ),
    );
  }
}
