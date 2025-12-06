// lib/core/theme/theme_controller.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController {
  ThemeController._();
  static final ThemeController instance = ThemeController._();

  static const String _prefKey = 'theme_is_dark';

  /// Expose the current theme mode as a ValueNotifier so the app can rebuild immediately.
  final ValueNotifier<ThemeMode> themeMode = ValueNotifier(ThemeMode.light);

  /// Load persisted theme from SharedPreferences
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_prefKey) ?? false;
    themeMode.value = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  /// Toggle theme and persist
  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final currentlyDark = themeMode.value == ThemeMode.dark;
    final newDark = !currentlyDark;
    themeMode.value = newDark ? ThemeMode.dark : ThemeMode.light;
    await prefs.setBool(_prefKey, newDark);
  }

  /// Set explicitly and persist
  Future<void> setThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    themeMode.value = mode;
    await prefs.setBool(_prefKey, mode == ThemeMode.dark);
  }
}