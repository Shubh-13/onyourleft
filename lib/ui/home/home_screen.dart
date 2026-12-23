import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../recording/permission_gateway.dart';
import '../../recording/recover_session.dart';
import '../../state/home_overview.dart';
import '../../state/providers.dart';
import 'activity_tile.dart';
import 'gps_status_card.dart';
import 'overview_section.dart';
import 'session_banner.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recents = ref.watch(recentsProvider);
    final completed = ref.watch(completedActivitiesProvider);
    ref.watch(prefsControllerProvider);
    final units = ref.read(prefsControllerProvider.notifier).units;
    final overview = completed.maybeWhen(
      data: buildHomeOverview,
      orElse: () => HomeOverview.empty,
    );

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Text(
            'Ready to record?',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          const SessionBanner(),
          const GpsStatusCard(),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _start(context, ref, ActivityType.run),
                  icon: const Icon(Icons.directions_run_rounded),
                  label: const Text('Start run'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _start(context, ref, ActivityType.walk),
                  icon: const Icon(Icons.directions_walk_rounded),
                  label: const Text('Start walk'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          OverviewSection(overview: overview, units: units),
          const SizedBox(height: 22),
          Text('Recent activity', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          recents.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Text('$error'),
            data: (activities) {
              if (activities.isEmpty) {
                return const Card(
                  child: ListTile(
                    title: Text('No activities yet'),
                    subtitle: Text('Start a run or walk to see it here.'),
                  ),
                );
              }
              return Column(
                children: [
                  for (final activity in activities.take(5))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ActivityTile(activity: activity, units: units),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _start(
    BuildContext context,
    WidgetRef ref,
    ActivityType type,
  ) async {
    final session = ref.read(sessionControllerProvider);
    if (session.isActive) {
      context.push('/record');
      return;
    }
    final permissions =
        await ref.read(permissionGatewayProvider).requestForRecording();
    ref.invalidate(permissionSnapshotProvider);
    if (context.mounted) {
      await recoverSessionIfPermitted(context, ref);
    }
    if (!context.mounted) {
      return;
    }
    if (ref.read(sessionControllerProvider).isActive) {
      return;
    }
    if (!permissions.canRecord) {
      final message = permissions.location == LocationReadiness.coarseOnly
          ? 'Approximate location cannot be used for recording.'
          : 'Precise location is required to record.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    context.push('/record?type=${type.storageValue}');
  }
}
