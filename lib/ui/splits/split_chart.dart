import 'package:domain/domain.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart' hide Split;

class SplitChart extends StatelessWidget {
  const SplitChart({
    super.key,
    required this.splits,
    required this.direction,
  });

  final List<Split> splits;
  final SplitDirection direction;

  @override
  Widget build(BuildContext context) {
    if (splits.isEmpty) {
      return const SizedBox.shrink();
    }
    final accent = Theme.of(context).colorScheme.primary;
    final values = [
      for (final split in splits)
        direction == SplitDirection.timePerDistance
            ? (split.paceSecPerKm ?? 0) / 60
            : split.distanceMeters,
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
        child: SizedBox(
          height: 180,
          child: BarChart(
            BarChartData(
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(show: false),
              barGroups: [
                for (var i = 0; i < values.length; i++)
                  BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: values[i],
                        color: accent,
                        width: values.length > 40 ? 4 : 10,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
