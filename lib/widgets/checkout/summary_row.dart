import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/utils/price_format.dart';
import '../common/animated_price.dart';

class SummaryRow extends StatelessWidget {
  const SummaryRow({super.key, required this.label, required this.value, this.isTotal = false});

  final String label;
  final double value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          isTotal
              ? AppText.title(label, size: 16)
              : AppText.body(label, size: 14, color: AppColors.muted(context)),
          const Spacer(),
          isTotal
              ? AnimatedPrice(value: value, size: 30, countUp: true)
              : AppText.title(value.asPrice, size: 15, weight: FontWeight.w600),
        ],
      ),
    );
  }
}
