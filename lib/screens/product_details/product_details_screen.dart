import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/cart_controller.dart';
import '../../controllers/product_details_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/utils/app_snackbar.dart';
import '../../models/product.dart';
import '../../widgets/cart/cart_badge_button.dart';
import '../../widgets/common/bottom_action_bar.dart';
import '../../widgets/common/morph_button.dart';
import '../../widgets/common/round_icon_button.dart';
import '../cart/cart_screen.dart';
import '../../widgets/product/discount_tag.dart';
import '../../widgets/product/price_row.dart';
import '../../widgets/product/product_image_gallery.dart';
import '../../widgets/product/rating_tag.dart';
import '../../widgets/product/stock_tag.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.initialProduct});

  final Product initialProduct;

  @override
  Widget build(BuildContext context) {
    final detailsController = Get.put(
      ProductDetailsController(initialProduct),
      tag: '${initialProduct.id}',
    );
    final cartController = Get.find<CartController>();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: AppColors.transparent,
        leadingWidth: 72.w,
        leading: Center(
          child: RoundIconButton(icon: Icons.arrow_back_rounded, onTap: Get.back),
        ),
        actions: [
          CartBadgeButton(onTap: () => Get.to(() => const CartScreen())),
          SizedBox(width: 16.w),
        ],
      ),
      bottomNavigationBar: Obx(() {
        final product = detailsController.product.value;

        return BottomActionBar(
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.caption('Price'),
                  AppText.price(product.discountedPrice, size: 28),
                ],
              ),
              SizedBox(width: 20.w),
              Expanded(
                child: MorphButton(
                  label: product.inStock ? 'Add to cart' : 'Sold out',
                  icon: Icons.shopping_bag_outlined,
                  enabled: product.inStock,
                  onPressed: () async {
                    final added = cartController.addToCart(product);
                    if (!added) AppSnackbar.show('Stock limit reached', 'You already have every available unit in your bag.', isError: true);
                    return added;
                  },
                ),
              ),
            ],
          ),
        );
      }),
      body: Obx(() {
        final product = detailsController.product.value;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductImageGallery(product: product, height: 0.5.sh),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.label(product.brandOrCategory, color: AppColors.primary),
                    SizedBox(height: 8.h),
                    AppText.heading(product.title, size: 32),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        RatingTag(rating: product.rating, size: 13),
                        SizedBox(width: 12.w),
                        StockTag(stock: product.stock),
                      ],
                    ),
                    SizedBox(height: 22.h),
                    Row(
                      children: [
                        Expanded(child: PriceRow(product: product, priceSize: 34, oldPriceSize: 15)),
                        if (product.hasDiscount) DiscountTag(percent: product.discountPercentage, size: 12),
                      ],
                    ),
                    SizedBox(height: 22.h),
                    Divider(height: 1, color: AppColors.border(context)),
                    SizedBox(height: 22.h),
                    AppText.label('About this item'),
                    SizedBox(height: 10.h),
                    AppText.body(product.description, color: AppColors.muted(context)),
                  ]
                      .animate(interval: 45.ms, delay: 150.ms)
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
