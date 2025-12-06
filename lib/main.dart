// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/services/proximity_service.dart';
import 'core/services/storage_service.dart';
import 'core/services/vibration_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';

import 'features/counter/state/counter_controller.dart';
import 'features/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // load persisted theme first so app doesn't flash default theme
  await ThemeController.instance.loadTheme();

  final proximity = ProximityService();
  final vibr = VibrationService();
  final storage = StorageService();

  final controller = CounterController(
    proximityService: proximity,
    vibrationService: vibr,
    storageService: storage,
  );

  await controller.init();

  // sync controller's theme value with ThemeController initially
  final initialIsDark = ThemeController.instance.themeMode.value == ThemeMode.dark;
  await controller.setThemeIsDark(initialIsDark);

  // keep controller in sync when ThemeController changes (so UI inside controller reflects theme too)
  ThemeController.instance.themeMode.addListener(() {
    final isDark = ThemeController.instance.themeMode.value == ThemeMode.dark;
    // setThemeIsDark is async but we don't need to await here
    controller.setThemeIsDark(isDark);
  });

  runApp(
    ChangeNotifierProvider.value(
      value: controller,
      child: MyApp(controller: controller),
    ),
  );
}

class MyApp extends StatelessWidget {
  final CounterController controller;
  const MyApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    // Rebuild MaterialApp when themeMode changes
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance.themeMode,
      builder: (context, themeMode, _) {
        return MaterialApp(
          title: 'Push-Ups Counter',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}