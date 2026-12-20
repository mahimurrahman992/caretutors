import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';

class StockTag extends StatelessWidget {
  const StockTag({super.key, required this.stock});

  final int stock;

  @override
  Widget build(BuildContext context) {
    final color = stock == 0
        ? AppColors.danger
        : stock < 10
            ? AppColors.rating
            : AppColors.success;
    final label = stock == 0
        ? 'Out of stock'
        : stock < 10
            ? 'Only $stock left'
            : 'In stock · $stock';

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.r,
            height: 6.r,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 6.w),
          AppText.caption(label, size: 11, weight: FontWeight.w700, color: color),
        ],
      ),
    );
  }
}
