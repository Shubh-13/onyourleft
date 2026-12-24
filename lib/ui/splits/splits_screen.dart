import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' hide Split;

import '../../routing/navigation.dart';
import '../../state/providers.dart';
import '../format/display_format.dart';
import 'split_chart.dart';

class SplitsScreen extends ConsumerStatefulWidget {
  const SplitsScreen({super.key, required this.activityId});

  final String activityId;

  @override
  ConsumerState<SplitsScreen> createState() => _SplitsScreenState();
}

class _SplitsScreenState extends ConsumerState<SplitsScreen> {
  late SplitKind _kind;
  late SplitDirection _direction;
  late final TextEditingController _intervalController;
  List<SplitSample> _samples = const [];
  List<Split> _splits = const [];
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(prefsControllerProvider.notifier);
    _kind = prefs.splitKind;
    _direction = _kind == SplitKind.distance
        ? SplitDirection.timePerDistance
        : SplitDirection.distancePerTime;
    final units = prefs.units;
    final initial = _kind == SplitKind.distance
        ? displayDistanceMeters(prefs.splitDistanceMeters, units).toString()
        : (prefs.splitDurationMs / 60000).toString();
    _intervalController = TextEditingController(text: initial);
    _load();
  }

  @override
  void dispose() {
    _intervalController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final rows = await ref
        .read(sampleRepositoryProvider)
        .splitProjection(widget.activityId);
    _samples = [
      for (final row in rows)
        SplitSample(
          timestampEpochMs: row.timestampEpochMs,
          movingElapsedMs: row.movingElapsedMs,
          cumulativeDistanceMeters: row.cumulativeDistanceMeters,
        ),
    ];
    _recompute();
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  void _recompute() {
    final units = ref.read(prefsControllerProvider.notifier).units;
    final raw = double.tryParse(_intervalController.text.trim());
    if (raw == null || raw <= 0) {
      setState(() {
        _error = 'Enter a positive interval.';
        _splits = const [];
      });
      return;
    }

    try {
      final interval = _intervalFor(raw, units);
      final splits = computeSplits(
        samples: _samples,
        interval: interval,
        direction: _direction,
      );
      setState(() {
        _error = null;
        _splits = splits;
      });
    } on ArgumentError catch (error) {
      setState(() {
        _error =
            error.message?.toString() ??
            'That interval produces too many splits. Choose a larger interval.';
        _splits = const [];
      });
    }
  }

  SplitInterval _intervalFor(double raw, UnitSystem units) {
    if (_direction == SplitDirection.timePerDistance) {
      final meters = units == UnitSystem.metric
          ? kilometersToMeters(raw)
          : milesToMeters(raw);
      return SplitInterval.distance(meters);
    }
    return SplitInterval.time((raw * 60000).round());
  }

  Future<void> _persistDefaults() async {
    final prefs = ref.read(prefsControllerProvider.notifier);
    final units = prefs.units;
    final raw = double.tryParse(_intervalController.text.trim());
    if (raw == null || raw <= 0) {
      return;
    }
    await prefs.setSplitKind(_kind);
    if (_kind == SplitKind.distance) {
      final meters = units == UnitSystem.metric
          ? kilometersToMeters(raw)
          : milesToMeters(raw);
      await prefs.setSplitDistanceMeters(meters);
    } else {
      await prefs.setSplitDurationMs((raw * 60000).round());
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(prefsControllerProvider);
    final units = ref.read(prefsControllerProvider.notifier).units;

    return PopScope(
      canPop: canLeave(context),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          popOrGo(context, fallback: '/activity/${widget.activityId}');
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Back',
            onPressed: () =>
                popOrGo(context, fallback: '/activity/${widget.activityId}'),
            icon: const Icon(Icons.arrow_back),
          ),
          title: const Text('Splits'),
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                children: [
                  SegmentedButton<SplitKind>(
                    segments: const [
                      ButtonSegment(
                        value: SplitKind.distance,
                        label: Text('Distance'),
                      ),
                      ButtonSegment(value: SplitKind.time, label: Text('Time')),
                    ],
                    selected: {_kind},
                    onSelectionChanged: (value) {
                      setState(() {
                        _kind = value.first;
                        _direction = _kind == SplitKind.distance
                            ? SplitDirection.timePerDistance
                            : SplitDirection.distancePerTime;
                      });
                      _recompute();
                      _persistDefaults();
                    },
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<SplitDirection>(
                    segments: const [
                      ButtonSegment(
                        value: SplitDirection.timePerDistance,
                        label: Text('Time / distance'),
                      ),
                      ButtonSegment(
                        value: SplitDirection.distancePerTime,
                        label: Text('Distance / time'),
                      ),
                    ],
                    selected: {_direction},
                    onSelectionChanged: (value) {
                      setState(() {
                        _direction = value.first;
                        _kind = _direction == SplitDirection.timePerDistance
                            ? SplitKind.distance
                            : SplitKind.time;
                      });
                      _recompute();
                      _persistDefaults();
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _intervalController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: _kind == SplitKind.distance
                          ? 'Interval (${distanceUnitLabel(units)})'
                          : 'Interval (minutes)',
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onChanged: (_) {
                      _recompute();
                      _persistDefaults();
                    },
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.error_outline),
                        title: const Text('Cannot compute splits'),
                        subtitle: Text(_error!),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SplitChart(splits: _splits, direction: _direction),
                  const SizedBox(height: 12),
                  for (final split in _splits)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          title: Text(
                            split.partial
                                ? 'Split ${split.index + 1} · partial'
                                : 'Split ${split.index + 1}',
                          ),
                          subtitle: Text(
                            '${formatDistance(split.distanceMeters, units)} ${distanceUnitLabel(units)} · ${formatDurationMs(split.durationMs)}',
                          ),
                          trailing: Text(
                            _direction == SplitDirection.timePerDistance
                                ? '${formatPace(split.paceSecPerKm, units)} ${paceUnitLabel(units)}'
                                : '${formatDistance(split.distanceMeters, units)} ${distanceUnitLabel(units)}',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
