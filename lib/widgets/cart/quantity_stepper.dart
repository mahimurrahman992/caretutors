import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../common/pressable_scale.dart';

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    this.canIncrement = true,
  });

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final bool canIncrement;

  @override
  Widget build(BuildContext context) {
    final canDecrement = quantity > 1;
    final disabledColor = AppColors.muted(context).withValues(alpha: 0.4);

    return Container(
      height: 36.r,
      decoration: BoxDecoration(
        color: AppColors.surfaceAlt(context),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PressableScale(
            onTap: canDecrement ? onDecrement : null,
            scale: 0.8,
            child: SizedBox(
              width: 36.r,
              height: 36.r,
              child: Icon(Icons.remove_rounded, size: 18.sp, color: canDecrement ? AppColors.text(context) : disabledColor),
            ),
          ),
          SizedBox(
            width: 24.w,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: ScaleTransition(scale: animation, child: child),
              ),
              child: KeyedSubtree(
                key: ValueKey(quantity),
                child: AppText.title('$quantity', size: 14, align: TextAlign.center),
              ),
            ),
          ),
          PressableScale(
            onTap: canIncrement ? onIncrement : null,
            scale: 0.8,
            child: SizedBox(
              width: 36.r,
              height: 36.r,
              child: Icon(Icons.add_rounded, size: 18.sp, color: canIncrement ? AppColors.text(context) : disabledColor),
            ),
          ),
        ],
      ),
    );
  }
}
