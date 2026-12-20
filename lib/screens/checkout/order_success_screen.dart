import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/utils/price_format.dart';
import '../../widgets/common/pill_button.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key, required this.total, required this.itemCount});

  final double total;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 180.r,
                  height: 180.r,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 180.r,
                        height: 180.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.success.withValues(alpha: 0.12),
                        ),
                      )
                          .animate(onPlay: (controller) => controller.repeat())
                          .scale(begin: const Offset(0.6, 0.6), end: const Offset(1.1, 1.1), duration: 1800.ms)
                          .fadeOut(duration: 1800.ms),
                      Container(
                        width: 112.r,
                        height: 112.r,
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.success),
                        child: Icon(Icons.check_rounded, size: 56.sp, color: AppColors.white)
                            .animate(delay: 500.ms)
                            .scale(begin: Offset.zero, end: const Offset(1, 1), duration: 500.ms, curve: Curves.elasticOut),
                      ).animate(delay: 250.ms).scale(
                            begin: Offset.zero,
                            end: const Offset(1, 1),
                            duration: 600.ms,
                            curve: Curves.easeOutBack,
                          ),
                    ],
                  ),
                ),
                SizedBox(height: 32.h),
                AppText.heading('Order placed', size: 38, align: TextAlign.center),
                SizedBox(height: 10.h),
                AppText.body(
                  'Thank you! Your $itemCount ${itemCount == 1 ? 'item is' : 'items are'} on the way. '
                  'We charged ${total.asPrice} including delivery.',
                  color: AppColors.muted(context),
                  align: TextAlign.center,
                ),
                SizedBox(height: 32.h),
                PillButton(
                  label: 'Continue shopping',
                  icon: Icons.arrow_back_rounded,
                  onTap: () => Navigator.of(context).popUntil((route) => route.isFirst),
                ),
              ]
                  .animate(interval: 80.ms, delay: 400.ms)
                  .fadeIn(duration: 450.ms)
                  .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic),
            ),
          ),
        ),
      ),
    );
  }
}
