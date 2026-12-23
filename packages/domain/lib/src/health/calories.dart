import '../models/activity_type.dart';

/// Default body mass used when the home overview has no user weight.
const double defaultCalorieWeightKg = 70;

/// Distance factors in kcal per kg per km.
///
/// Running uses 1.036 and walking uses 0.57. When distance is 0, the estimate
/// falls back to MET × weight × hours (run 9.8 MET, walk 3.5 MET).
const double runKcalPerKgKm = 1.036;
const double walkKcalPerKgKm = 0.57;
const double runMet = 9.8;
const double walkMet = 3.5;

/// Estimated kilocalories from activity type, distance, and duration.
double estimateCaloriesKcal({
  required ActivityType type,
  required double distanceMeters,
  required int durationMs,
  double weightKg = defaultCalorieWeightKg,
}) {
  if (weightKg <= 0 || distanceMeters < 0 || durationMs < 0) {
    return 0;
  }
  if (distanceMeters > 0) {
    final factor = switch (type) {
      ActivityType.run => runKcalPerKgKm,
      ActivityType.walk => walkKcalPerKgKm,
    };
    return factor * weightKg * (distanceMeters / 1000);
  }
  if (durationMs == 0) {
    return 0;
  }
  final met = switch (type) {
    ActivityType.run => runMet,
    ActivityType.walk => walkMet,
  };
  return met * weightKg * (durationMs / 3600000);
}
