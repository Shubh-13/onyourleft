import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../recording/permission_gateway.dart';
import '../../recording/recover_session.dart';
import '../../state/providers.dart';

class GpsStatusCard extends ConsumerWidget {
  const GpsStatusCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshot = ref.watch(permissionSnapshotProvider);
    return snapshot.when(
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
      data: (value) => _GpsCard(snapshot: value),
    );
  }
}

class _GpsCard extends ConsumerWidget {
  const _GpsCard({required this.snapshot});

  final PermissionSnapshot snapshot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (title, subtitle) = switch (snapshot.location) {
      LocationReadiness.ready => (
          'GPS ready',
          snapshot.notificationsGranted
              ? 'Precise location is available for recording.'
              : 'Allow notifications so recording can continue in the background.',
        ),
      LocationReadiness.coarseOnly => (
          'Precise location needed',
          'Approximate location cannot record a run or walk.',
        ),
      LocationReadiness.needsPermission => (
          'Location permission needed',
          'Grant precise location before starting a session.',
        ),
      LocationReadiness.unavailable => (
          'Recording is available on Android',
          'This build can still review saved activities.',
        ),
    };

    return Card(
      child: ListTile(
        leading: Icon(
          snapshot.canRecord ? Icons.gps_fixed : Icons.gps_off,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: snapshot.location == LocationReadiness.unavailable
            ? null
            : TextButton(
                onPressed: () async {
                  await ref.read(permissionGatewayProvider).requestForRecording();
                  ref.invalidate(permissionSnapshotProvider);
                  if (context.mounted) {
                    await recoverSessionIfPermitted(context, ref);
                  }
                },
                child: Text(snapshot.canRecord ? 'Check' : 'Allow'),
              ),
      ),
    );
  }
}
