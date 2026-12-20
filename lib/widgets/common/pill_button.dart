import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import 'pressable_scale.dart';

class PillButton extends StatelessWidget {
  const PillButton({super.key, required this.label, required this.onTap, this.icon});

  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.text(context),
          borderRadius: BorderRadius.circular(40.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18.sp, color: AppColors.background(context)),
              SizedBox(width: 8.w),
            ],
            AppText.button(label, size: 14, color: AppColors.background(context)),
          ],
        ),
      ),
    );
  }
}
