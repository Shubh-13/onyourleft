import 'package:domain/domain.dart';
import 'package:test/test.dart';

void main() {
  test('identical points have zero distance', () {
    expect(
      haversineMeters(
        latitude1: 12.97,
        longitude1: 77.59,
        latitude2: 12.97,
        longitude2: 77.59,
      ),
      0,
    );
  });

  test('one degree of latitude is about 111.2 km', () {
    final meters = haversineMeters(
      latitude1: 0,
      longitude1: 0,
      latitude2: 1,
      longitude2: 0,
    );
    expect(meters, closeTo(111195, 50));
  });

  test('one degree of longitude at the equator is about 111.2 km', () {
    final meters = haversineMeters(
      latitude1: 0,
      longitude1: 0,
      latitude2: 0,
      longitude2: 1,
    );
    expect(meters, closeTo(111195, 50));
  });

  test('distance is symmetric', () {
    final ab = haversineMeters(
      latitude1: 28.6139,
      longitude1: 77.2090,
      latitude2: 19.0760,
      longitude2: 72.8777,
    );
    final ba = haversineMeters(
      latitude1: 19.0760,
      longitude1: 72.8777,
      latitude2: 28.6139,
      longitude2: 77.2090,
    );
    expect(ab, closeTo(ba, 1e-6));
    expect(ab, greaterThan(1000000));
  });
}
