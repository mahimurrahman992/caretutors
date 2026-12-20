import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/cart_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../common/round_icon_button.dart';

class CartBadgeButton extends StatelessWidget {
  const CartBadgeButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          RoundIconButton(icon: Icons.shopping_bag_outlined, onTap: onTap),
          Positioned(
            top: -4.r,
            right: -4.r,
            child: Obx(() {
              final count = cartController.itemCount;
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                switchInCurve: Curves.easeOutBack,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
                child: count == 0
                    ? const SizedBox.shrink(key: ValueKey(0))
                    : Container(
                        key: ValueKey(count),
                        constraints: BoxConstraints(minWidth: 20.r, minHeight: 20.r),
                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: AppColors.background(context), width: 2),
                        ),
                        child: AppText.caption(
                          count > 99 ? '99+' : '$count',
                          size: 10,
                          weight: FontWeight.w800,
                          color: AppColors.onPrimary,
                        ),
                      ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
