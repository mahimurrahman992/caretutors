import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_constants.dart';
import '../../models/product.dart';
import 'product_card.dart';

class ProductSliverGrid extends StatelessWidget {
  const ProductSliverGrid({super.key, required this.products, required this.onProductTap});

  final List<Product> products;
  final ValueChanged<Product> onProductTap;

  static SliverGridDelegate get gridDelegate => SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        childAspectRatio: 0.64,
      );

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: gridDelegate,
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(product: product, onTap: () => onProductTap(product))
            .animate(key: ValueKey(product.id))
            .fadeIn(duration: 350.ms, delay: ((index % AppConstants.pageSize) * 40).ms)
            .slideY(begin: 0.06, end: 0, curve: Curves.easeOutCubic);
      },
    );
  }
}
