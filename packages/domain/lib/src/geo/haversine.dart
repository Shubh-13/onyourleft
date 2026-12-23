import 'dart:math' as math;

/// Mean Earth radius used by the haversine formula, in meters.
const double earthRadiusMeters = 6371000;

/// Geodesic distance in meters between two WGS84 coordinates.
double haversineMeters({
  required double latitude1,
  required double longitude1,
  required double latitude2,
  required double longitude2,
}) {
  final lat1 = _toRadians(latitude1);
  final lat2 = _toRadians(latitude2);
  final dLat = _toRadians(latitude2 - latitude1);
  final dLon = _toRadians(longitude2 - longitude1);

  final sinDLat = math.sin(dLat / 2);
  final sinDLon = math.sin(dLon / 2);
  final a = sinDLat * sinDLat +
      math.cos(lat1) * math.cos(lat2) * sinDLon * sinDLon;
  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  return earthRadiusMeters * c;
}

double _toRadians(double degrees) => degrees * math.pi / 180;
