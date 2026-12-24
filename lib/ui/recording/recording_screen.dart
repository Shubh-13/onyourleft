import 'dart:async';

import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recording/recording.dart';

import '../../recording/permission_gateway.dart';
import '../../recording/wakelock_gateway.dart';
import '../../routing/navigation.dart';
import '../../state/providers.dart';
import '../map/track_map.dart';
import 'recording_sheet.dart';

class RecordingScreen extends ConsumerStatefulWidget {
  const RecordingScreen({super.key, this.startType});

  final ActivityType? startType;

  @override
  ConsumerState<RecordingScreen> createState() => _RecordingScreenState();
}

class _RecordingScreenState extends ConsumerState<RecordingScreen>
    with WidgetsBindingObserver {
  final List<MapTrackPoint> _points = [];
  int _lastSequence = -1;
  StreamSubscription<RecordingSnapshot>? _subscription;
  Timer? _ticker;
  RecordingSnapshot _snapshot = RecordingSnapshot.idle();
  DateTime? _snapshotAt;
  String? _activityId;
  String? _error;
  bool _starting = false;
  late final WakelockGateway _wakelock;

  @override
  void initState() {
    super.initState();
    _wakelock = ref.read(wakelockGatewayProvider);
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _subscription?.cancel();
    _ticker?.cancel();
    unawaited(_wakelock.setEnabled(false));
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_reloadTrack());
    }
  }

  Future<void> _bootstrap() async {
    final recording = ref.read(recordingGatewayProvider);
    final keepOn = ref.read(prefsControllerProvider.notifier).keepScreenOn;
    await _wakelock.setEnabled(keepOn);

    _subscription = recording.snapshots().listen(_onSnapshot);
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _snapshot.status == RecordingStatus.recording) {
        setState(() {});
      }
    });

    var snapshot = ref.read(sessionControllerProvider);
    if (!snapshot.isActive && widget.startType != null) {
      setState(() => _starting = true);
      try {
        final permissions = await ref
            .read(permissionGatewayProvider)
            .requestForRecording();
        if (!permissions.canRecord) {
          throw StateError(
            permissions.location == LocationReadiness.coarseOnly
                ? 'Approximate location cannot be used for recording.'
                : 'Precise location is required to record.',
          );
        }
        snapshot = await recording.start(widget.startType!);
        ref.read(sessionControllerProvider.notifier).apply(snapshot);
      } catch (error) {
        setState(() {
          _error = '$error';
          _starting = false;
        });
        return;
      }
      setState(() => _starting = false);
    } else if (!snapshot.isActive) {
      snapshot = await recording.currentSnapshot();
      ref.read(sessionControllerProvider.notifier).apply(snapshot);
    }

    _activityId = snapshot.activityId;
    await _reloadTrack();
    _onSnapshot(snapshot);
  }

  void _onSnapshot(RecordingSnapshot snapshot) {
    ref.read(sessionControllerProvider.notifier).apply(snapshot);
    _snapshot = snapshot;
    _snapshotAt = DateTime.now();
    _activityId = snapshot.activityId ?? _activityId;
    final sample = snapshot.latestSample;
    if (sample == null) {
      setState(() {});
      return;
    }
    if (_lastSequence >= 0 && sample.sequence > _lastSequence + 1) {
      unawaited(_reloadTrack());
      return;
    }
    if (sample.sequence > _lastSequence) {
      _points.add(
        MapTrackPoint(
          segmentIndex: sample.segmentIndex,
          latitude: sample.latitude,
          longitude: sample.longitude,
        ),
      );
      _lastSequence = sample.sequence;
    }
    setState(() {});
  }

  Future<void> _reloadTrack() async {
    final id = _activityId;
    if (id == null) {
      return;
    }
    final points = await ref.read(sampleRepositoryProvider).mapTrack(id);
    if (!mounted) {
      return;
    }
    setState(() {
      _points
        ..clear()
        ..addAll(points);
      _lastSequence = points.isEmpty ? -1 : points.length - 1;
    });
  }

  Future<void> _pauseResume() async {
    final recording = ref.read(recordingGatewayProvider);
    final paused =
        ref.read(sessionControllerProvider).status == RecordingStatus.paused;
    try {
      final snapshot = paused
          ? await recording.resume()
          : await recording.pause();
      _onSnapshot(snapshot);
    } catch (error) {
      _showError('$error');
    }
  }

  Future<void> _stop() async {
    try {
      final id = await ref.read(recordingGatewayProvider).stop();
      ref.read(sessionControllerProvider.notifier).clear();
      ref.read(historyEpochProvider.notifier).bump();
      await _wakelock.setEnabled(false);
      if (mounted) {
        context.pushReplacement('/activity/$id/save');
      }
    } catch (error) {
      _showError('$error');
    }
  }

  void _showError(String message) {
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  RecordingSnapshot _displayedSnapshot(RecordingSnapshot snapshot) {
    if (snapshot.status != RecordingStatus.recording || _snapshotAt == null) {
      return snapshot;
    }
    final extraMs = DateTime.now().difference(_snapshotAt!).inMilliseconds;
    if (extraMs <= 0) {
      return snapshot;
    }
    return RecordingSnapshot(
      status: snapshot.status,
      movingDurationMs: snapshot.movingDurationMs + extraMs,
      distanceMeters: snapshot.distanceMeters,
      gpsLocked: snapshot.gpsLocked,
      activityId: snapshot.activityId,
      type: snapshot.type,
      lastLatitude: snapshot.lastLatitude,
      lastLongitude: snapshot.lastLongitude,
      latestSample: snapshot.latestSample,
    );
  }

  void _leaveRecording() {
    popOrGo(context);
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(prefsControllerProvider);
    final units = ref.read(prefsControllerProvider.notifier).units;
    final snapshot = _displayedSnapshot(ref.watch(sessionControllerProvider));

    return PopScope(
      canPop: canLeave(context),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          popOrGo(context);
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: TrackMap(points: _points, follow: true, rounded: false),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: IconButton.filledTonal(
                    onPressed: _leaveRecording,
                    icon: const Icon(Icons.close),
                  ),
                ),
              ),
            ),
            if (_starting) const Center(child: CircularProgressIndicator()),
            if (_error != null)
              Center(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(_error!),
                  ),
                ),
              ),
            Align(
              alignment: Alignment.bottomCenter,
              child: RecordingSheet(
                snapshot: snapshot,
                units: units,
                onPauseResume: _pauseResume,
                onStop: _stop,
                onClose: _leaveRecording,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
