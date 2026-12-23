/// Shared preference keys. Split keys never rewrite stored activities.
abstract final class PreferenceKeys {
  static const unitSystem = 'unitSystem';
  static const splitKind = 'splitKind';
  static const splitDistanceMeters = 'splitDistanceMeters';
  static const splitDurationMs = 'splitDurationMs';
  static const keepScreenOnDuringRecording = 'keepScreenOnDuringRecording';
  static const accentColorHex = 'accentColorHex';
}

/// Starting values used only when a preference has never been set.
abstract final class PreferenceDefaults {
  static const unitSystem = 'METRIC';
  static const splitKind = 'DISTANCE';
  static const splitDistanceMeters = 1000.0;
  static const splitDurationMs = 60000;
  static const keepScreenOnDuringRecording = false;
  static const accentColorHex = '#3DDC97';
}
