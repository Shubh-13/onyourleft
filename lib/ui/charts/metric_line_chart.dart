import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

class MetricLineChart extends StatelessWidget {
  const MetricLineChart({
    super.key,
    required this.title,
    required this.spots,
    this.unit = '',
    this.minSpan,
  });

  final String title;
  final List<FlSpot> spots;
  final String unit;
  final double? minSpan;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            SizedBox(
              height: 160,
              child: spots.length < 2
                  ? const Center(child: Text('Not enough samples'))
                  : LineChart(
                      LineChartData(
                        minX: spots.first.x,
                        maxX: spots.last.x,
                        minY: _axisMin(spots, minSpan),
                        maxY: _axisMax(spots, minSpan),
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        lineTouchData: const LineTouchData(enabled: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: spots,
                            isCurved: false,
                            color: accent,
                            barWidth: 3,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(
                              show: true,
                              color: accent.withValues(alpha: 0.16),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
            if (unit.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  unit,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

double? _axisMin(List<FlSpot> spots, double? minSpan) {
  final bounds = _axisBounds(spots, minSpan);
  return bounds?.$1;
}

double? _axisMax(List<FlSpot> spots, double? minSpan) {
  final bounds = _axisBounds(spots, minSpan);
  return bounds?.$2;
}

(double, double)? _axisBounds(List<FlSpot> spots, double? minSpan) {
  if (minSpan == null || minSpan <= 0 || spots.isEmpty) {
    return null;
  }
  var minY = spots.first.y;
  var maxY = spots.first.y;
  for (final spot in spots) {
    if (spot.y < minY) {
      minY = spot.y;
    }
    if (spot.y > maxY) {
      maxY = spot.y;
    }
  }
  final span = maxY - minY;
  if (span >= minSpan) {
    return (minY, maxY);
  }
  final mid = (minY + maxY) / 2;
  return (mid - minSpan / 2, mid + minSpan / 2);
}
