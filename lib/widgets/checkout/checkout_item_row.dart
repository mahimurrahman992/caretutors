import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/utils/price_format.dart';
import '../../models/cart_item.dart';
import '../common/app_network_image.dart';

class CheckoutItemRow extends StatelessWidget {
  const CheckoutItemRow({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Container(
            width: 52.r,
            height: 52.r,
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              color: AppColors.surfaceAlt(context),
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: AppNetworkImage(url: item.thumbnail),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.title(item.title, size: 14, maxLines: 1),
                SizedBox(height: 2.h),
                AppText.caption('${item.quantity} × ${item.unitPrice.asPrice}', size: 11),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          AppText.title(item.lineTotal.asPrice, size: 14),
        ],
      ),
    );
  }
}
