import 'package:shared_preferences/shared_preferences.dart';

import '../models/session.dart';

class StorageService {
  static const _sessionsKey = 'sessions_list';
  static const _dailyGoalKey = 'daily_goal';
  static const _weightKgKey = 'weight_kg';
  static const _themeDarkKey = 'theme_is_dark';

  Future<List<Session>> loadSessions() async {
    final p = await SharedPreferences.getInstance();
    final list = p.getStringList(_sessionsKey) ?? [];
    return list.map((s) => Session.fromJson(s)).toList();
  }

  Future<void> saveSession(Session s) async {
    final p = await SharedPreferences.getInstance();
    final list = p.getStringList(_sessionsKey) ?? [];
    list.insert(0, s.toJson()); // newest first
    await p.setStringList(_sessionsKey, list);
  }

  Future<void> clearSessions() async {
    final p = await SharedPreferences.getInstance();
    await p.remove(_sessionsKey);
  }

  Future<int> getDailyGoal() async {
    final p = await SharedPreferences.getInstance();
    return p.getInt(_dailyGoalKey) ?? 30;
  }

  Future<void> setDailyGoal(int goal) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_dailyGoalKey, goal);
  }

  Future<double> getWeightKg() async {
    final p = await SharedPreferences.getInstance();
    return p.getDouble(_weightKgKey) ?? 70.0;
  }

  Future<void> setWeightKg(double kg) async {
    final p = await SharedPreferences.getInstance();
    await p.setDouble(_weightKgKey, kg);
  }

  Future<bool> getThemeIsDark() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(_themeDarkKey) ?? false;
  }

  Future<void> setThemeIsDark(bool v) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_themeDarkKey, v);
  }
}