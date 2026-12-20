import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/utils/price_format.dart';
import '../../models/cart_item.dart';
import '../common/animated_price.dart';
import '../common/app_network_image.dart';
import '../common/pressable_scale.dart';
import 'quantity_stepper.dart';

class CartItemTile extends StatelessWidget {
  const CartItemTile({
    super.key,
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(item.productId),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 24.w),
        decoration: BoxDecoration(
          color: AppColors.danger.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(22.r),
        ),
        child: Icon(Icons.delete_outline_rounded, color: AppColors.danger, size: 24.sp),
      ),
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(color: AppColors.border(context)),
        ),
        child: Row(
          children: [
            Container(
              width: 92.r,
              height: 92.r,
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColors.surfaceAlt(context),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: AppNetworkImage(url: item.thumbnail),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: AppText.title(item.title, size: 14, maxLines: 2)),
                      PressableScale(
                        onTap: onRemove,
                        scale: 0.8,
                        child: Padding(
                          padding: EdgeInsets.only(left: 8.w),
                          child: Icon(Icons.close_rounded, size: 18.sp, color: AppColors.muted(context)),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  AppText.caption('${item.unitPrice.asPrice} each', size: 11),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      QuantityStepper(
                        quantity: item.quantity,
                        canIncrement: item.quantity < item.stock,
                        onIncrement: onIncrement,
                        onDecrement: onDecrement,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: AnimatedPrice(value: item.lineTotal, size: 20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
