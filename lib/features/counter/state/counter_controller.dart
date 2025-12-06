// lib/features/counter/state/counter_controller.dart
import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/models/session.dart';
import '../../../core/services/calories_service.dart';
import '../../../core/services/proximity_service.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/services/vibration_service.dart';


class CounterController extends ChangeNotifier {
  final ProximityService proximityService;
  final VibrationService vibrationService;
  final StorageService storageService;

  // runtime state
  int _count = 0;
  bool _isStarted = false;
  bool _prevNear = false;

  DateTime? _sessionStart;
  int _elapsedSeconds = 0;
  Timer? _timer;

  // persisted
  List<Session> _history = [];
  int _dailyGoal = 30;
  double _weightKg = 70.0;
  bool _themeIsDark = false;

  // subscription
  late StreamSubscription<bool> _sensorSub;

  CounterController({
    required this.proximityService,
    required this.vibrationService,
    required this.storageService,
  });

  // getters
  int get count => _count;
  bool get isStarted => _isStarted;
  int get elapsedSeconds => _elapsedSeconds;
  List<Session> get history => List.unmodifiable(_history);
  int get dailyGoal => _dailyGoal;
  double get weightKg => _weightKg;
  bool get themeIsDark => _themeIsDark;

  double get progressToGoal {
    if (_dailyGoal <= 0) return 0.0;
    return (_count / _dailyGoal).clamp(0.0, 1.0);
  }

  // initialization
  Future<void> init() async {
    _history = await storageService.loadSessions();
    _dailyGoal = await storageService.getDailyGoal();
    _weightKg = await storageService.getWeightKg();
    _themeIsDark = await storageService.getThemeIsDark();

    _sensorSub = proximityService.listen().listen(_onProximityEvent);
    notifyListeners();
  }

  // proximity event handler
  void _onProximityEvent(bool isNear) {
    if (_isStarted) {
      if (isNear && !_prevNear) {
        _count++;
        vibrationService.vibrateShort();
        // auto-save & pause if reached goal
        if (_count >= _dailyGoal) {
          _autoSaveAndPause();
        }
        notifyListeners();
      }
    }
    _prevNear = isNear;
  }

  // start / pause
  void toggleStartPause() {
    _isStarted = !_isStarted;
    if (_isStarted) {
      _sessionStart ??= DateTime.now();
      _startTimer();
    } else {
      // on pause: autosave if there is progress
      _stopTimer();
      if (_count > 0) {
        saveCurrentSession();
      }
    }
    notifyListeners();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _elapsedSeconds++;
      notifyListeners();
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> reset({bool saveSession = false}) async {
    if (saveSession && _count > 0) {
      await saveCurrentSession();
    }
    _count = 0;
    _elapsedSeconds = 0;
    _sessionStart = null;
    _isStarted = false;
    _stopTimer();
    notifyListeners();
  }

  // save session
  Future<void> saveCurrentSession() async {
    if (_count <= 0) return;
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final duration = _elapsedSeconds;
    final calories = CaloriesService.estimateCalories(_count, weightKg: _weightKg);
    final s = Session(
      id: id,
      date: DateTime.now(),
      count: _count,
      durationSeconds: duration,
      calories: calories,
    );
    await storageService.saveSession(s);
    _history.insert(0, s);
    notifyListeners();
  }

  Future<void> clearHistory() async {
    await storageService.clearSessions();
    _history.clear();
    notifyListeners();
  }

  // setters for settings
  Future<void> setDailyGoal(int goal) async {
    _dailyGoal = goal;
    await storageService.setDailyGoal(goal);
    notifyListeners();
  }

  Future<void> setWeightKg(double kg) async {
    _weightKg = kg;
    await storageService.setWeightKg(kg);
    notifyListeners();
  }

  Future<void> setThemeIsDark(bool v) async {
    _themeIsDark = v;
    await storageService.setThemeIsDark(v);
    notifyListeners();
  }

  // helper: estimate calories for UI
  double estimateCaloriesFor(int countArg) => CaloriesService.estimateCalories(countArg, weightKg: _weightKg);

  // autosave & pause when reach goal
  Future<void> _autoSaveAndPause() async {
    // stop session and timer
    _isStarted = false;
    _stopTimer();
    await saveCurrentSession();
    notifyListeners();
  }

  // cleanup
  @override
  void dispose() {
    _sensorSub.cancel();
    _timer?.cancel();
    super.dispose();
  }
}