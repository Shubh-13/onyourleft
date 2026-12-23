import '../models/activity_type.dart';

/// Fallback stride lengths used when the device step counter is unavailable.
///
/// Running assumes 1.20 m per step. Walking assumes 0.75 m per step.
const double runStrideMeters = 1.20;
const double walkStrideMeters = 0.75;

/// Distance-based step estimate for the home overview.
int estimateSteps({
  required ActivityType type,
  required double distanceMeters,
}) {
  if (distanceMeters <= 0) {
    return 0;
  }
  final stride = switch (type) {
    ActivityType.run => runStrideMeters,
    ActivityType.walk => walkStrideMeters,
  };
  return (distanceMeters / stride).round();
}

/// Prefer a device counter when present; otherwise use the distance fallback.
int stepsForOverview({
  required ActivityType type,
  required double distanceMeters,
  int? deviceSteps,
}) {
  if (deviceSteps != null && deviceSteps >= 0) {
    return deviceSteps;
  }
  return estimateSteps(type: type, distanceMeters: distanceMeters);
}
