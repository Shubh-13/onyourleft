/// A pause during recording. [resumedAtEpochMs] is null while still paused.
class PauseInterval {
  const PauseInterval({
    required this.pausedAtEpochMs,
    this.resumedAtEpochMs,
    this.id,
    this.activityId,
  });

  final int? id;
  final String? activityId;
  final int pausedAtEpochMs;
  final int? resumedAtEpochMs;

  bool get isOpen => resumedAtEpochMs == null;

  /// Duration of this interval. Open intervals use [untilEpochMs] as the end.
  int durationMs({required int untilEpochMs}) {
    final end = resumedAtEpochMs ?? untilEpochMs;
    final duration = end - pausedAtEpochMs;
    return duration < 0 ? 0 : duration;
  }
}
