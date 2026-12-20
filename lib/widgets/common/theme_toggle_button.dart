import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/theme_controller.dart';
import 'round_icon_button.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Center(
      child: Obx(
        () => RoundIconButton(
          icon: themeController.isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          onTap: themeController.toggleTheme,
        ),
      ),
    );
  }
}
