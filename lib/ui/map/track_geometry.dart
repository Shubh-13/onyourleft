import 'package:data/data.dart';

List<List<MapTrackPoint>> splitTrackBySegment(List<MapTrackPoint> points) {
  if (points.isEmpty) {
    return const [];
  }
  final segments = <List<MapTrackPoint>>[];
  var current = <MapTrackPoint>[points.first];
  for (var i = 1; i < points.length; i++) {
    final point = points[i];
    if (point.segmentIndex != current.last.segmentIndex) {
      if (current.length >= 2) {
        segments.add(current);
      }
      current = <MapTrackPoint>[point];
    } else {
      current.add(point);
    }
  }
  if (current.length >= 2) {
    segments.add(current);
  } else if (current.length == 1 && segments.isEmpty) {
    segments.add(current);
  }
  return segments;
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
