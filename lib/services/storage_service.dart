import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService extends GetxService {
  static StorageService get to => Get.find<StorageService>();

  static const String _themeKey = 'theme_mode';
  static const String _tokenKey = 'access_token';
  static const String _cartKey = 'cart_items';

  late final SharedPreferences _prefs;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  ThemeMode get themeMode {
    final value = _prefs.getString(_themeKey);
    if (value == ThemeMode.light.name) return ThemeMode.light;
    if (value == ThemeMode.dark.name) return ThemeMode.dark;
    return ThemeMode.system;
  }

  Future<void> saveThemeMode(ThemeMode mode) => _prefs.setString(_themeKey, mode.name);

  String? get token => _prefs.getString(_tokenKey);

  Future<void> saveToken(String token) => _prefs.setString(_tokenKey, token);

  Future<void> clearToken() => _prefs.remove(_tokenKey);

  List<Map<String, dynamic>> getCart() {
    final raw = _prefs.getString(_cartKey);
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List).map((item) => Map<String, dynamic>.from(item)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveCart(List<Map<String, dynamic>> items) => _prefs.setString(_cartKey, jsonEncode(items));

  Future<void> clearCart() => _prefs.remove(_cartKey);

  Future<void> clearAll() => _prefs.clear();
}
