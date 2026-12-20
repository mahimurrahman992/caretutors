import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_text.dart';
import '../../models/product.dart';

class PriceRow extends StatelessWidget {
  const PriceRow({super.key, required this.product, this.priceSize = 20, this.oldPriceSize = 12});

  final Product product;
  final double priceSize;
  final double oldPriceSize;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          AppText.price(product.discountedPrice, size: priceSize),
          if (product.hasDiscount) ...[
            SizedBox(width: 6.w),
            AppText.oldPrice(product.price, size: oldPriceSize),
          ],
        ],
      ),
    );
  }
}
