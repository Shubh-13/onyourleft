import 'package:domain/domain.dart';
import 'package:test/test.dart';

void main() {
  test('metric and imperial conversions round-trip', () {
    expect(metersToKilometers(1500), 1.5);
    expect(metersToMiles(metersPerMile), 1);
    expect(metersToFeet(1), closeTo(feetPerMeter, 1e-9));
    expect(paceSecPerKmToSecPerMile(300), closeTo(482.8032, 1e-4));
    expect(displayDistanceMeters(1609.344, UnitSystem.imperial), 1);
    expect(displayElevationMeters(10, UnitSystem.imperial), closeTo(32.808, 1e-3));
  });

  test('calorie estimate uses type, distance, and duration', () {
    final run = estimateCaloriesKcal(
      type: ActivityType.run,
      distanceMeters: 5000,
      durationMs: 1800000,
    );
    expect(run, closeTo(1.036 * 70 * 5, 1e-9));

    final walk = estimateCaloriesKcal(
      type: ActivityType.walk,
      distanceMeters: 2000,
      durationMs: 1800000,
    );
    expect(walk, closeTo(0.57 * 70 * 2, 1e-9));

    final stationary = estimateCaloriesKcal(
      type: ActivityType.run,
      distanceMeters: 0,
      durationMs: 10000,
    );
    expect(stationary, 0);

    final barelyMoved = estimateCaloriesKcal(
      type: ActivityType.run,
      distanceMeters: 8,
      durationMs: 15000,
    );
    expect(barelyMoved, 0);
  });

  test('steps use the device counter or a distance fallback', () {
    expect(
      estimateSteps(type: ActivityType.run, distanceMeters: 1200),
      1000,
    );
    expect(
      estimateSteps(type: ActivityType.walk, distanceMeters: 750),
      1000,
    );
    expect(
      stepsForOverview(
        type: ActivityType.run,
        distanceMeters: 1200,
        deviceSteps: 980,
      ),
      980,
    );
    expect(
      stepsForOverview(
        type: ActivityType.run,
        distanceMeters: 1200,
      ),
      1000,
    );
  });
}
