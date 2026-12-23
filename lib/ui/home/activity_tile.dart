import 'package:domain/domain.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../format/display_format.dart';

class ActivityTile extends StatelessWidget {
  const ActivityTile({
    super.key,
    required this.activity,
    required this.units,
  });

  final Activity activity;
  final UnitSystem units;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: () => context.push('/activity/${activity.id}'),
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: Icon(
            activity.type == ActivityType.run
                ? Icons.directions_run_rounded
                : Icons.directions_walk_rounded,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(activityTypeLabel(activity.type)),
        subtitle: Text(formatWhen(activity.startedAtEpochMs)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${formatDistance(activity.distanceMeters, units)} ${distanceUnitLabel(units)}',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            Text(
              formatDurationMs(activity.movingDurationMs),
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
