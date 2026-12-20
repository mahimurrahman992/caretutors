import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import 'pill_button.dart';

class StatusView extends StatelessWidget {
  const StatusView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 36.w, vertical: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 104.r,
              height: 104.r,
              decoration: BoxDecoration(color: AppColors.surfaceAlt(context), shape: BoxShape.circle),
              child: Icon(icon, size: 42.sp, color: AppColors.muted(context)),
            )
                .animate(onPlay: (controller) => controller.repeat(reverse: true))
                .moveY(begin: -4, end: 4, duration: 1800.ms, curve: Curves.easeInOut),
            SizedBox(height: 24.h),
            AppText.heading(title, size: 26, align: TextAlign.center),
            SizedBox(height: 8.h),
            AppText.body(message, color: AppColors.muted(context), align: TextAlign.center),
            if (actionLabel != null && onAction != null) ...[
              SizedBox(height: 24.h),
              PillButton(label: actionLabel!, onTap: onAction!),
            ],
          ]
              .animate(interval: 60.ms)
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic),
        ),
      ),
    );
  }
}
