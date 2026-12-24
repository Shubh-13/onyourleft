import 'package:data/data.dart';

/// Split a track into pause-separated segments, keeping single-point segments
/// so a stationary activity can still show a marker.
List<List<MapTrackPoint>> splitTrackBySegment(List<MapTrackPoint> points) {
  if (points.isEmpty) {
    return const [];
  }
  final segments = <List<MapTrackPoint>>[];
  var current = <MapTrackPoint>[points.first];
  for (var i = 1; i < points.length; i++) {
    final point = points[i];
    if (point.segmentIndex != current.last.segmentIndex) {
      segments.add(current);
      current = <MapTrackPoint>[point];
    } else {
      current.add(point);
    }
  }
  segments.add(current);
  return segments;
}

/// True when every point sits on essentially the same coordinate.
bool trackIsStationary(List<MapTrackPoint> points) {
  if (points.isEmpty) {
    return true;
  }
  final first = points.first;
  for (final point in points) {
    if ((point.latitude - first.latitude).abs() >= 0.00005 ||
        (point.longitude - first.longitude).abs() >= 0.00005) {
      return false;
    }
  }
  return true;
}

List<T> downsampleSeries<T>(List<T> values, {int maxPoints = 160}) {
  if (values.length <= maxPoints) {
    return values;
  }
  final step = (values.length - 1) / (maxPoints - 1);
  return [
    for (var i = 0; i < maxPoints; i++) values[(i * step).round()],
  ];
}
