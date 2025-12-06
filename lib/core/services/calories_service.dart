// lib/services/calories_service.dart
class CaloriesService {
  /// Estimate calories burned for [pushUps] for a user with [weightKg].
  /// Default weight: 70 kg. This is a heuristic approximation.
  static double estimateCalories(int pushUps, {double weightKg = 70.0}) {
    const basePerPushUpAt70kg = 0.5; // kcal per push-up at 70kg (approx)
    return pushUps * basePerPushUpAt70kg * (weightKg / 70.0);
  }
}