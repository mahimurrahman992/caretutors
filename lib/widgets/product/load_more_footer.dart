import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../common/pressable_scale.dart';

class LoadMoreFooter extends StatelessWidget {
  const LoadMoreFooter({
    super.key,
    required this.isLoading,
    required this.hasError,
    required this.hasMore,
    required this.onRetry,
  });

  final bool isLoading;
  final bool hasError;
  final bool hasMore;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    Widget child = const SizedBox.shrink(key: ValueKey('idle'));

    if (isLoading) {
      child = SizedBox(
        key: const ValueKey('loading'),
        width: 22.r,
        height: 22.r,
        child: const CircularProgressIndicator(strokeWidth: 2.2),
      );
    } else if (hasError) {
      child = PressableScale(
        key: const ValueKey('error'),
        onTap: onRetry,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.refresh_rounded, size: 18.sp, color: AppColors.primary),
            SizedBox(width: 6.w),
            AppText.caption("Couldn't load more. Tap to retry", color: AppColors.text(context)),
          ],
        ),
      );
    } else if (!hasMore) {
      child = KeyedSubtree(key: const ValueKey('end'), child: AppText.caption("That's everything for now"));
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Center(
        child: AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: child),
      ),
    );
  }
}
