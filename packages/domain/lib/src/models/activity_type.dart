/// V1 activity types. Stored as `RUN` or `WALK`.
enum ActivityType {
  run,
  walk;

  String get storageValue => switch (this) {
        ActivityType.run => 'RUN',
        ActivityType.walk => 'WALK',
      };

  static ActivityType fromStorage(String value) {
    return switch (value) {
      'RUN' => ActivityType.run,
      'WALK' => ActivityType.walk,
      _ => throw ArgumentError.value(value, 'value', 'Unknown activity type'),
    };
  }
}
