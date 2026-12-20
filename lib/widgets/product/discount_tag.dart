import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';

class DiscountTag extends StatelessWidget {
  const DiscountTag({super.key, required this.percent, this.size = 10});

  final double percent;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20.r)),
      child: AppText.caption('-${percent.round()}%', size: size, weight: FontWeight.w800, color: AppColors.onPrimary),
    );
  }
}
