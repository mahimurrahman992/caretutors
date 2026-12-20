import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';

class ProductSearchField extends StatelessWidget {
  const ProductSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.h,
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        children: [
          SizedBox(width: 16.w),
          Icon(Icons.search_rounded, size: 22.sp, color: AppColors.muted(context)),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
              style: AppText.style(size: 14, weight: FontWeight.w600, color: AppColors.text(context)),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: 'Search products, brands…',
                hintStyle: AppText.style(size: 14, color: AppColors.muted(context)),
              ),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, child) => AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
              child: value.text.isEmpty
                  ? SizedBox(width: 16.w)
                  : IconButton(
                      onPressed: onClear,
                      icon: Icon(Icons.close_rounded, size: 20.sp, color: AppColors.muted(context)),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
