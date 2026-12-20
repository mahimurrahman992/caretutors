import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class AppSnackbar {
  AppSnackbar._();

  static void show(String title, String message, {bool isError = false}) {
    Get.closeAllSnackbars();
    Get.snackbar(
      title,
      message,
      titleText: AppText.title(title, size: 14, color: AppColors.white),
      messageText: AppText.caption(message, color: AppColors.white.withValues(alpha: 0.8)),
      icon: Icon(
        isError ? Icons.error_outline_rounded : Icons.check_circle_outline_rounded,
        color: AppColors.white,
      ),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isError ? AppColors.danger : (Get.isDarkMode ? AppColors.darkSurfaceAlt : AppColors.lightText),
      margin: EdgeInsets.all(16.r),
      borderRadius: 18.r,
      duration: const Duration(seconds: 2),
    );
  }
}
