import 'package:domain/domain.dart';
import 'package:material_ui/material_ui.dart';

import '../../state/home_overview.dart';
import '../format/display_format.dart';
import '../theme/accent.dart';

class OverviewSection extends StatelessWidget {
  const OverviewSection({
    super.key,
    required this.overview,
    required this.units,
  });

  final HomeOverview overview;
  final UnitSystem units;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Overview', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _AccentStatCard(
                icon: Icons.route_rounded,
                label: 'Distance',
                value: formatDistance(overview.distanceMeters, units, fractionDigits: 1),
                unit: distanceUnitLabel(units),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _DarkStatCard(
                icon: Icons.timer_outlined,
                label: 'Duration',
                value: formatCompactDurationMs(overview.durationMs),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _DarkStatCard(
                icon: Icons.local_fire_department_outlined,
                label: 'Calories',
                value: overview.caloriesKcal.round().toString(),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _DarkStatCard(
                icon: Icons.directions_walk_rounded,
                label: 'Steps',
                value: overview.steps.toString(),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _DarkStatCard(
                icon: Icons.flag_outlined,
                label: 'Sessions',
                value: overview.sessions.toString(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AccentStatCard extends StatelessWidget {
  const _AccentStatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
  });

  final IconData icon;
  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      height: 118,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accent,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: darkBackground),
          const Spacer(),
          Text(
            label,
            style: const TextStyle(
              color: darkBackground,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text.rich(
            TextSpan(
              text: value,
              style: const TextStyle(
                color: darkBackground,
                fontSize: 26,
                fontWeight: FontWeight.w800,
              ),
              children: [
                TextSpan(
                  text: ' $unit',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkStatCard extends StatelessWidget {
  const _DarkStatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 118,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
          const Spacer(),
          Text(
            label,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
