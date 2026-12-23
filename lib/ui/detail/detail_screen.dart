import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../state/providers.dart';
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
    final activity =
        await ref.read(activityRepositoryProvider).getById(widget.activityId);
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

  @override
  Widget build(BuildContext context) {
    ref.watch(prefsControllerProvider);
    final units = ref.read(prefsControllerProvider.notifier).units;

    return FutureBuilder<_DetailData>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: const Text('Activity')),
            body: Center(child: Text('${snapshot.error}')),
          );
        }
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final data = snapshot.data!;
        return Scaffold(
          appBar: AppBar(title: Text(activityTypeLabel(data.activity.type))),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              SizedBox(
                height: 260,
                child: TrackMap(points: data.track),
              ),
              const SizedBox(height: 16),
              DetailMetrics(activity: data.activity, units: units),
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
        );
      },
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
