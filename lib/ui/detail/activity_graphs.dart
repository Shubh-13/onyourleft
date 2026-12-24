import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../charts/metric_line_chart.dart';
import '../format/display_format.dart';
import '../map/track_geometry.dart';

class ActivityGraphs extends StatelessWidget {
  const ActivityGraphs({
    super.key,
    required this.pace,
    required this.elevation,
    required this.heartRate,
    required this.units,
  });

  final List<PaceGraphPoint> pace;
  final List<ElevationGraphPoint> elevation;
  final List<HeartRateGraphPoint> heartRate;
  final UnitSystem units;

  @override
  Widget build(BuildContext context) {
    final paceSpots = downsampleSeries(_paceSpots(pace));
    final distanceSpots = downsampleSeries(_distanceSpots(pace, units));
    final elevationSpots = downsampleSeries(_elevationSpots(elevation, units));
    final heartSpots = downsampleSeries(_heartSpots(heartRate));

    return Column(
      children: [
        if (paceSpots.length >= 2) ...[
          MetricLineChart(
            key: const Key('graph-pace'),
            title: 'Pace',
            spots: paceSpots,
            unit: 'min ${paceUnitLabel(units)}',
          ),
          const SizedBox(height: 12),
        ],
        if (distanceSpots.length >= 2) ...[
          MetricLineChart(
            key: const Key('graph-distance'),
            title: 'Distance',
            spots: distanceSpots,
            unit: distanceUnitLabel(units),
          ),
          const SizedBox(height: 12),
        ],
        if (elevationSpots.length >= 2) ...[
          MetricLineChart(
            key: const Key('graph-elevation'),
            title: 'Elevation',
            spots: elevationSpots,
            unit: elevationUnitLabel(units),
            minSpan: displayElevationMeters(25, units),
          ),
          const SizedBox(height: 12),
        ] else if (heartSpots.length >= 2) ...[
          MetricLineChart(
            key: const Key('graph-heart-rate'),
            title: 'Heart rate',
            spots: heartSpots,
            unit: 'bpm',
          ),
          const SizedBox(height: 12),
        ],
        if (elevationSpots.length >= 2 && heartSpots.length >= 2) ...[
          MetricLineChart(
            key: const Key('graph-heart-rate'),
            title: 'Heart rate',
            spots: heartSpots,
            unit: 'bpm',
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

List<FlSpot> _paceSpots(List<PaceGraphPoint> points) {
  final spots = <FlSpot>[];
  for (var i = 1; i < points.length; i++) {
    final previous = points[i - 1];
    final current = points[i];
    final deltaDistance =
        current.cumulativeDistanceMeters - previous.cumulativeDistanceMeters;
    final deltaSeconds =
        (current.movingElapsedMs - previous.movingElapsedMs) / 1000;
    double? paceSecPerKm;
    if (deltaDistance > 1 && deltaSeconds > 0) {
      paceSecPerKm = deltaSeconds / (deltaDistance / 1000);
    } else if (current.speedMps != null && current.speedMps! > 0.4) {
      paceSecPerKm = 1000 / current.speedMps!;
    }
    if (paceSecPerKm == null || paceSecPerKm > 1800) {
      continue;
    }
    spots.add(FlSpot(current.movingElapsedMs / 60000, paceSecPerKm / 60));
  }
  return spots;
}

List<FlSpot> _distanceSpots(List<PaceGraphPoint> points, UnitSystem units) {
  return [
    for (final point in points)
      FlSpot(
        point.movingElapsedMs / 60000,
        displayDistanceMeters(point.cumulativeDistanceMeters, units),
      ),
  ];
}

List<FlSpot> _elevationSpots(
  List<ElevationGraphPoint> points,
  UnitSystem units,
) {
  final smoothed = smoothElevationSeries([
    for (final point in points) point.altitudeMeters,
  ]);
  return [
    for (var i = 0; i < points.length && i < smoothed.length; i++)
      FlSpot(
        points[i].movingElapsedMs / 60000,
        displayElevationMeters(smoothed[i], units),
      ),
  ];
}

List<FlSpot> _heartSpots(List<HeartRateGraphPoint> points) {
  if (points.isEmpty) {
    return const [];
  }
  final start = points.first.timestampEpochMs;
  return [
    for (final point in points)
      FlSpot((point.timestampEpochMs - start) / 60000, point.bpm.toDouble()),
  ];
}
