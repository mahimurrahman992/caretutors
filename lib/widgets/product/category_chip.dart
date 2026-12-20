import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../common/pressable_scale.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({super.key, required this.label, required this.isSelected, required this.onTap});

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.92,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.text(context) : AppColors.surface(context),
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(color: isSelected ? AppColors.text(context) : AppColors.border(context)),
        ),
        child: AppText.caption(
          label,
          size: 13,
          weight: FontWeight.w700,
          color: isSelected ? AppColors.background(context) : AppColors.text(context),
        ),
      ),
    );
  }
}
