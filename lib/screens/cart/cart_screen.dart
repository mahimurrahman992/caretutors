import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/cart_controller.dart';
import '../../core/theme/app_text.dart';
import '../../widgets/cart/cart_item_tile.dart';
import '../../widgets/common/animated_price.dart';
import '../../widgets/common/bottom_action_bar.dart';
import '../../widgets/common/morph_button.dart';
import '../../widgets/common/round_icon_button.dart';
import '../../widgets/common/status_view.dart';
import '../checkout/checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 72.w,
        leading: Center(child: RoundIconButton(icon: Icons.arrow_back_rounded, onTap: Get.back)),
        title: AppText.appBarTitle('Your bag'),
      ),
      body: Obx(() {
        if (cartController.items.isEmpty) {
          return StatusView(
            icon: Icons.shopping_bag_outlined,
            title: 'Your bag is empty',
            message: 'Looks like you have not added anything yet. Let’s find something you will love.',
            actionLabel: 'Start shopping',
            onAction: Get.back,
          );
        }

        return ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
          itemCount: cartController.items.length,
          separatorBuilder: (context, index) => SizedBox(height: 12.h),
          itemBuilder: (context, index) {
            final item = cartController.items[index];
            return CartItemTile(
              key: ValueKey(item.productId),
              item: item,
              onIncrement: () => cartController.increment(item.productId),
              onDecrement: () => cartController.decrement(item.productId),
              onRemove: () => cartController.remove(item.productId),
            )
                .animate(key: ValueKey('cart-${item.productId}'))
                .fadeIn(duration: 350.ms, delay: (index * 50).ms)
                .slideX(begin: 0.08, end: 0, curve: Curves.easeOutCubic);
          },
        );
      }),
      bottomNavigationBar: Obx(() {
        if (cartController.items.isEmpty) return const SizedBox.shrink();

        return BottomActionBar(
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.caption('Grand total · ${cartController.itemCount} items'),
                  AnimatedPrice(value: cartController.subtotal, size: 30),
                ],
              ),
              SizedBox(width: 20.w),
              Expanded(
                child: MorphButton(
                  label: 'Checkout',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: () async => true,
                  nextPage: () => const CheckoutScreen(),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
