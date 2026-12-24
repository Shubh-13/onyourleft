/// Optional heart-rate reading. Cadence may differ from GPS.
class HeartRateSample {
  const HeartRateSample({
    required this.timestampEpochMs,
    required this.bpm,
    this.id,
    this.activityId,
  });

  final int? id;
  final String? activityId;
  final int timestampEpochMs;
  final int bpm;
}
