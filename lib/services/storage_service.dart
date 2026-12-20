import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService extends GetxService {
  static StorageService get to => Get.find<StorageService>();

  late final GetStorage _box;
  late final SharedPreferences _prefs;
  late final Box<String> _hive;

  Future<StorageService> init() async {
    await GetStorage.init();
    _box = GetStorage();
    _prefs = await SharedPreferences.getInstance();
    await Hive.initFlutter();
    _hive = await Hive.openBox<String>('app_box');
    return this;
  }

  ThemeMode get themeMode {
    final value = _box.read<String>('theme_mode');
    if (value == 'light') return ThemeMode.light;
    if (value == 'dark') return ThemeMode.dark;
    return ThemeMode.system;
  }

  Future<void> saveThemeMode(ThemeMode mode) => _box.write('theme_mode', mode.name);

  String? get token => _prefs.getString('access_token');

  Future<void> saveToken(String token) => _prefs.setString('access_token', token);

  Future<void> clearToken() => _prefs.remove('access_token');

  List<Map<String, dynamic>> getCart() {
    final raw = _hive.get('cart');
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List).map((e) => Map<String, dynamic>.from(e)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveCart(List<Map<String, dynamic>> items) => _hive.put('cart', jsonEncode(items));

  Future<void> clearCart() => _hive.delete('cart');

  Future<void> saveJson(String key, dynamic data) => _hive.put(key, jsonEncode(data));

  dynamic readJson(String key) {
    final raw = _hive.get(key);
    return raw == null ? null : jsonDecode(raw);
  }

  Future<void> remove(String key) => _hive.delete(key);

  Future<void> clearAll() async {
    await _box.erase();
    await _prefs.clear();
    await _hive.clear();
  }
}