import 'package:domain/domain.dart';
import 'package:material_ui/material_ui.dart';

import '../format/display_format.dart';

class DetailMetrics extends StatelessWidget {
  const DetailMetrics({
    super.key,
    required this.activity,
    required this.units,
  });

  final Activity activity;
  final UnitSystem units;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${formatDistance(activity.distanceMeters, units)} ${distanceUnitLabel(units)}',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        Text(
          formatWhen(activity.startedAtEpochMs),
          style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            _DetailStat(
              label: 'Duration',
              value: formatDurationMs(activity.movingDurationMs),
            ),
            const SizedBox(width: 8),
            _DetailStat(
              label: 'Pace',
              value:
                  '${formatPace(activity.avgPaceSecPerKm, units)} ${paceUnitLabel(units)}',
            ),
            const SizedBox(width: 8),
            _DetailStat(
              label: 'Elev',
              value: activity.hasElevationData
                  ? formatElevation(activity.elevationGainMeters, units)
                  : '—',
            ),
          ],
        ),
        if (activity.hasHeartRateData) ...[
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(
                Icons.favorite_outline,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: const Text('Heart rate'),
              subtitle: Text(
                'Average ${activity.avgHeartRateBpm ?? '—'} bpm'
                '${activity.maxHeartRateBpm == null ? '' : ' · max ${activity.maxHeartRateBpm}'}',
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _DetailStat extends StatelessWidget {
  const _DetailStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
