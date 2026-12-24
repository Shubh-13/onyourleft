import '../models/activity_type.dart';

/// Default body mass used when the home overview has no user weight.
const double defaultCalorieWeightKg = 70;

/// Distance below this is treated as no movement, so a stationary session
/// does not earn a running or walking calorie estimate.
const double calorieMovementFloorMeters = 20;

/// Distance factors in kcal per kg per km.
///
/// Running uses 1.036 and walking uses 0.57.
const double runKcalPerKgKm = 1.036;
const double walkKcalPerKgKm = 0.57;

/// Estimated kilocalories from activity type and distance.
///
/// Duration is ignored. A session that barely moved, including a short
/// recording while standing still, estimates 0 kcal.
double estimateCaloriesKcal({
  required ActivityType type,
  required double distanceMeters,
  required int durationMs,
  double weightKg = defaultCalorieWeightKg,
}) {
  if (weightKg <= 0 || distanceMeters < 0 || durationMs < 0) {
    return 0;
  }
  if (distanceMeters < calorieMovementFloorMeters) {
    return 0;
  }
  final factor = switch (type) {
    ActivityType.run => runKcalPerKgKm,
    ActivityType.walk => walkKcalPerKgKm,
  };
  return factor * weightKg * (distanceMeters / 1000);
}
