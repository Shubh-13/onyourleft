import 'package:domain/domain.dart';

class HomeOverview {
  const HomeOverview({
    required this.distanceMeters,
    required this.durationMs,
    required this.sessions,
    required this.caloriesKcal,
    required this.steps,
  });

  final double distanceMeters;
  final int durationMs;
  final int sessions;
  final double caloriesKcal;
  final int steps;

  static const empty = HomeOverview(
    distanceMeters: 0,
    durationMs: 0,
    sessions: 0,
    caloriesKcal: 0,
    steps: 0,
  );
}

HomeOverview buildHomeOverview(
  List<Activity> activities, {
  int? deviceSteps,
}) {
  var distance = 0.0;
  var duration = 0;
  var calories = 0.0;
  var estimatedSteps = 0;
  for (final activity in activities) {
    if (activity.status != ActivityStatus.completed) {
      continue;
    }
    distance += activity.distanceMeters;
    duration += activity.movingDurationMs;
    calories += estimateCaloriesKcal(
      type: activity.type,
      distanceMeters: activity.distanceMeters,
      durationMs: activity.movingDurationMs,
    );
    estimatedSteps += estimateSteps(
      type: activity.type,
      distanceMeters: activity.distanceMeters,
    );
  }
  return HomeOverview(
    distanceMeters: distance,
    durationMs: duration,
    sessions: activities
        .where((activity) => activity.status == ActivityStatus.completed)
        .length,
    caloriesKcal: calories,
    steps: deviceSteps ?? estimatedSteps,
  );
}
