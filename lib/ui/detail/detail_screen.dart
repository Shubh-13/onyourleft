import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../routing/navigation.dart';
import '../../state/providers.dart';
import '../../storage/map_snapshot_store.dart';
import '../../storage/snapshot_file.dart';
import '../../storage/snapshot_image.dart';
import '../format/display_format.dart';
import '../map/track_map.dart';
import 'activity_graphs.dart';
import 'detail_metrics.dart';

class DetailScreen extends ConsumerStatefulWidget {
  const DetailScreen({super.key, required this.activityId});

  final String activityId;

  @override
  ConsumerState<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends ConsumerState<DetailScreen> {
  late Future<_DetailData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_DetailData> _load() async {
    final activity = await ref
        .read(activityRepositoryProvider)
        .getById(widget.activityId);
    if (activity == null) {
      throw StateError('Activity not found');
    }
    final samples = ref.read(sampleRepositoryProvider);
    final heart = ref.read(heartRateRepositoryProvider);
    return _DetailData(
      activity: activity,
      track: await samples.mapTrack(widget.activityId),
      pace: await samples.paceGraph(widget.activityId),
      elevation: activity.hasElevationData
          ? await samples.elevationGraph(widget.activityId)
          : const [],
      heartRate: activity.hasHeartRateData
          ? await heart.graph(widget.activityId)
          : const [],
    );
  }

  Future<void> _reload() async {
    setState(() {
      _future = _load();
    });
    await _future;
  }

  Future<void> _edit(Activity activity) async {
    final result = await showDialog<_EditResult>(
      context: context,
      builder: (context) => _EditActivityDialog(activity: activity),
    );
    if (result == null) {
      return;
    }
    await ref
        .read(activityRepositoryProvider)
        .updateMetadata(
          id: activity.id,
          title: result.title.isEmpty ? null : result.title,
          notes: result.notes.isEmpty ? null : result.notes,
        );
    ref.read(historyEpochProvider.notifier).bump();
    await _reload();
  }

  Future<void> _delete(Activity activity) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete activity?'),
          content: const Text(
            'This removes the activity and its recorded track.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
    if (confirmed != true) {
      return;
    }
    await ref.read(activityRepositoryProvider).deleteActivity(activity.id);
    await MapSnapshotStore().delete(activity.id);
    ref.read(historyEpochProvider.notifier).bump();
    if (mounted) {
      popOrGo(context);
    }
  }

  Widget _withBack({required Widget child}) {
    return PopScope(
      canPop: canLeave(context),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          popOrGo(context);
        }
      },
      child: child,
    );
  }

  PreferredSizeWidget _backAppBar({
    required String title,
    List<Widget>? actions,
  }) {
    return AppBar(
      leading: IconButton(
        tooltip: 'Back',
        onPressed: () => popOrGo(context),
        icon: const Icon(Icons.arrow_back),
      ),
      title: Text(title),
      actions: actions,
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(prefsControllerProvider);
    final units = ref.read(prefsControllerProvider.notifier).units;

    return FutureBuilder<_DetailData>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _withBack(
            child: Scaffold(
              appBar: _backAppBar(title: 'Activity'),
              body: Center(child: Text('${snapshot.error}')),
            ),
          );
        }
        if (!snapshot.hasData) {
          return _withBack(
            child: Scaffold(
              appBar: _backAppBar(title: 'Activity'),
              body: const Center(child: CircularProgressIndicator()),
            ),
          );
        }
        final data = snapshot.data!;
        final activity = data.activity;
        return _withBack(
          child: Scaffold(
            appBar: _backAppBar(
              title: activityDisplayTitle(activity),
              actions: [
                IconButton(
                  tooltip: 'Edit',
                  onPressed: () => _edit(activity),
                  icon: const Icon(Icons.edit_outlined),
                ),
                IconButton(
                  tooltip: 'Delete',
                  onPressed: () => _delete(activity),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              children: [
                SizedBox(
                  height: 260,
                  child: _ActivityMap(activity: activity, track: data.track),
                ),
                const SizedBox(height: 16),
                DetailMetrics(activity: activity, units: units),
                if (activity.notes != null &&
                    activity.notes!.trim().isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(activity.notes!),
                ],
                const SizedBox(height: 16),
                ActivityGraphs(
                  pace: data.pace,
                  elevation: data.elevation,
                  heartRate: data.heartRate,
                  units: units,
                ),
                FilledButton(
                  onPressed: () =>
                      context.push('/activity/${widget.activityId}/splits'),
                  child: const Text('View splits'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ActivityMap extends StatelessWidget {
  const _ActivityMap({required this.activity, required this.track});

  final Activity activity;
  final List<MapTrackPoint> track;

  @override
  Widget build(BuildContext context) {
    // Draw the stored samples on live tiles so a saved activity always shows
    // the route, or a point when the recording never left one place.
    if (track.isNotEmpty) {
      return TrackMap(points: track);
    }
    final path = activity.mapSnapshotPath;
    if (path != null && snapshotFileExists(path)) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: snapshotImage(path),
      );
    }
    return TrackMap(points: track);
  }
}

class _EditResult {
  const _EditResult({required this.title, required this.notes});

  final String title;
  final String notes;
}

class _EditActivityDialog extends StatefulWidget {
  const _EditActivityDialog({required this.activity});

  final Activity activity;

  @override
  State<_EditActivityDialog> createState() => _EditActivityDialogState();
}

class _EditActivityDialogState extends State<_EditActivityDialog> {
  late final TextEditingController _title;
  late final TextEditingController _notes;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.activity.title ?? '');
    _notes = TextEditingController(text: widget.activity.notes ?? '');
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit activity'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          TextField(
            controller: _notes,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(
              context,
              _EditResult(title: _title.text.trim(), notes: _notes.text.trim()),
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _DetailData {
  const _DetailData({
    required this.activity,
    required this.track,
    required this.pace,
    required this.elevation,
    required this.heartRate,
  });

  final Activity activity;
  final List<MapTrackPoint> track;
  final List<PaceGraphPoint> pace;
  final List<ElevationGraphPoint> elevation;
  final List<HeartRateGraphPoint> heartRate;
}
