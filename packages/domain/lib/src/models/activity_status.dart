/// Recording lifecycle. Stored as `RECORDING`, `PAUSED`, or `COMPLETED`.
enum ActivityStatus {
  recording,
  paused,
  completed;

  String get storageValue => switch (this) {
        ActivityStatus.recording => 'RECORDING',
        ActivityStatus.paused => 'PAUSED',
        ActivityStatus.completed => 'COMPLETED',
      };

  bool get isActive =>
      this == ActivityStatus.recording || this == ActivityStatus.paused;

  static ActivityStatus fromStorage(String value) {
    return switch (value) {
      'RECORDING' => ActivityStatus.recording,
      'PAUSED' => ActivityStatus.paused,
      'COMPLETED' => ActivityStatus.completed,
      _ => throw ArgumentError.value(value, 'value', 'Unknown activity status'),
    };
  }
}
