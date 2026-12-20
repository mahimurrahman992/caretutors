import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/cart_controller.dart';
import '../../controllers/checkout_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../widgets/checkout/checkout_item_row.dart';
import '../../widgets/checkout/summary_row.dart';
import '../../widgets/common/bottom_action_bar.dart';
import '../../widgets/common/morph_button.dart';
import '../../widgets/common/round_icon_button.dart';
import '../../widgets/common/section_card.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    final checkoutController = Get.find<CheckoutController>();
    final items = cartController.items.toList();

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 72.w,
        leading: Center(child: RoundIconButton(icon: Icons.arrow_back_rounded, onTap: Get.back)),
        title: AppText.appBarTitle('Checkout'),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
        children: [
          SectionCard(
            title: 'Your order',
            children: [
              for (final item in items) CheckoutItemRow(item: item),
            ],
          ),
          SizedBox(height: 24.h),
          SectionCard(
            title: 'Payment summary',
            children: [
              SummaryRow(label: 'Subtotal', value: checkoutController.subtotal),
              SummaryRow(label: 'Delivery', value: checkoutController.deliveryCharge),
              Divider(height: 20.h, color: AppColors.border(context)),
              SummaryRow(label: 'Total', value: checkoutController.total, isTotal: true),
            ],
          ),
        ]
            .animate(interval: 80.ms, delay: 250.ms)
            .fadeIn(duration: 400.ms)
            .slideY(begin: 0.1, end: 0, curve: Curves.easeOutCubic),
      ),
      bottomNavigationBar: BottomActionBar(
        child: MorphButton(
          label: 'Place order',
          icon: Icons.lock_outline_rounded,
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          onPressed: checkoutController.placeOrder,
          clearStack: true,
          nextPage: () => OrderSuccessScreen(
            total: checkoutController.lastOrderTotal,
            itemCount: checkoutController.lastOrderItemCount,
          ),
        ),
      ),
    );
  }
}
