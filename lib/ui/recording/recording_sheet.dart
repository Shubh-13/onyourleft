import 'package:domain/domain.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recording/recording.dart';

import '../format/display_format.dart';
import '../theme/accent.dart';

class RecordingSheet extends StatelessWidget {
  const RecordingSheet({
    super.key,
    required this.snapshot,
    required this.units,
    required this.onPauseResume,
    required this.onStop,
    required this.onClose,
  });

  final RecordingSnapshot snapshot;
  final UnitSystem units;
  final VoidCallback onPauseResume;
  final VoidCallback onStop;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final paused = snapshot.status == RecordingStatus.paused;
    final pace = livePaceSecPerKm(snapshot);
    final typeLabel = snapshot.type == ActivityType.walk ? 'Walk' : 'Run';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.95,
            ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            formatDurationMs(snapshot.movingDurationMs),
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            paused ? '$typeLabel paused' : '$typeLabel in progress',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _MapStat(
                label: 'Distance',
                value: formatDistance(snapshot.distanceMeters, units),
                unit: distanceUnitLabel(units),
              ),
              _MapStat(
                label: 'Pace',
                value: formatPace(pace, units),
                unit: paceUnitLabel(units),
              ),
              _MapStat(
                label: 'GPS',
                value: snapshot.gpsLocked ? 'Locked' : 'Searching',
                unit: '',
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filledTonal(
                onPressed: onClose,
                icon: const Icon(Icons.close),
              ),
              const SizedBox(width: 18),
              SizedBox(
                width: 68,
                height: 68,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: darkBackground,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: onPauseResume,
                  child: Icon(
                    paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                    size: 34,
                  ),
                ),
              ),
              const SizedBox(width: 18),
              IconButton.filledTonal(
                onPressed: onStop,
                icon: const Icon(Icons.stop_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Live pace in seconds per kilometer. Hide nonsense values while GPS is noisy
/// or the session has barely moved.
double? livePaceSecPerKm(RecordingSnapshot snapshot) {
  if (snapshot.distanceMeters < 20) {
    return null;
  }
  final speed = snapshot.latestSample?.speedMps;
  if (speed != null && speed >= 0.5) {
    return 1000 / speed;
  }
  if (snapshot.movingDurationMs <= 0) {
    return null;
  }
  final average = snapshot.movingDurationMs / snapshot.distanceMeters;
  if (!average.isFinite || average > 1800) {
    return null;
  }
  return average;
}

class _MapStat extends StatelessWidget {
  const _MapStat({
    required this.label,
    required this.value,
    required this.unit,
  });

  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Expanded(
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
          Text.rich(
            TextSpan(
              text: value,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
              children: [
                if (unit.isNotEmpty)
                  TextSpan(
                    text: ' $unit',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
