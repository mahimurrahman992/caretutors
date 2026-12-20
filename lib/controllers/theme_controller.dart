import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/storage_service.dart';

class ThemeController extends GetxController {
  final StorageService _storage = StorageService.to;

  late final Rx<ThemeMode> themeMode = _storage.themeMode.obs;

  bool get isDark {
    if (themeMode.value == ThemeMode.system) return Get.isPlatformDarkMode;
    return themeMode.value == ThemeMode.dark;
  }

  void toggleTheme() {
    themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark;
    Get.changeThemeMode(themeMode.value);
    _storage.saveThemeMode(themeMode.value);
  }
}
