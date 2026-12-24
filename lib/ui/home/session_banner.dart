import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recording/recording.dart';

import '../../state/providers.dart';

class SessionBanner extends ConsumerWidget {
  const SessionBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    if (!session.isActive) {
      return const SizedBox.shrink();
    }
    final paused = session.status == RecordingStatus.paused;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                paused ? 'Session recovered' : 'Recording in progress',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                paused
                    ? 'Resume the paused session or finish and save it.'
                    : 'Return to the live map or finish the session.',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () => _resume(context, ref, paused),
                      child: Text(paused ? 'Resume' : 'Open'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _finish(context, ref),
                      child: const Text('Finish'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _resume(
    BuildContext context,
    WidgetRef ref,
    bool paused,
  ) async {
    if (paused) {
      try {
        final snapshot = await ref.read(recordingGatewayProvider).resume();
        ref.read(sessionControllerProvider.notifier).apply(snapshot);
      } catch (error) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$error')),
          );
        }
        return;
      }
    }
    if (context.mounted) {
      context.push('/record');
    }
  }

  Future<void> _finish(BuildContext context, WidgetRef ref) async {
    try {
      final id = await ref.read(recordingGatewayProvider).stop();
      ref.read(sessionControllerProvider.notifier).clear();
      ref.read(historyEpochProvider.notifier).bump();
      if (context.mounted) {
        context.go('/activity/$id/save');
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$error')),
        );
      }
    }
  }
}
