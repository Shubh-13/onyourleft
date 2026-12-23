import 'package:domain/domain.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'preference_keys.dart';

/// Last split-view choice. Historical activities are never rewritten.
enum SplitKind {
  distance,
  time;

  String get storageValue => switch (this) {
        SplitKind.distance => 'DISTANCE',
        SplitKind.time => 'TIME',
      };

  static SplitKind fromStorage(String value) {
    return switch (value) {
      'DISTANCE' => SplitKind.distance,
      'TIME' => SplitKind.time,
      _ => throw ArgumentError.value(value, 'value', 'Unknown split kind'),
    };
  }
}

/// Display and recording preferences stored in `shared_preferences`.
///
/// Changing [splitKind], [splitDistanceMeters], or [splitDurationMs] never
/// rewrites historical activities. Splits are always recomputed from samples.
class ActivityPreferences {
  ActivityPreferences(this._prefs);

  final SharedPreferences _prefs;

  static Future<ActivityPreferences> open() async {
    return ActivityPreferences(await SharedPreferences.getInstance());
  }

  UnitSystem get unitSystem {
    final stored = _prefs.getString(PreferenceKeys.unitSystem);
    return switch (stored) {
      'IMPERIAL' => UnitSystem.imperial,
      _ => UnitSystem.metric,
    };
  }

  Future<void> setUnitSystem(UnitSystem value) {
    final stored = switch (value) {
      UnitSystem.metric => 'METRIC',
      UnitSystem.imperial => 'IMPERIAL',
    };
    return _prefs.setString(PreferenceKeys.unitSystem, stored);
  }

  SplitKind get splitKind {
    final stored = _prefs.getString(PreferenceKeys.splitKind);
    if (stored == null) {
      return SplitKind.distance;
    }
    return SplitKind.fromStorage(stored);
  }

  Future<void> setSplitKind(SplitKind value) {
    return _prefs.setString(PreferenceKeys.splitKind, value.storageValue);
  }

  /// Positive distance. [PreferenceDefaults.splitDistanceMeters] is only the
  /// starting value when unset.
  double get splitDistanceMeters {
    final stored = _prefs.getDouble(PreferenceKeys.splitDistanceMeters);
    if (stored == null || stored <= 0) {
      return PreferenceDefaults.splitDistanceMeters;
    }
    return stored;
  }

  Future<void> setSplitDistanceMeters(double meters) {
    if (meters <= 0) {
      throw ArgumentError.value(meters, 'meters', 'Must be positive');
    }
    return _prefs.setDouble(PreferenceKeys.splitDistanceMeters, meters);
  }

  /// Positive duration. [PreferenceDefaults.splitDurationMs] is only the
  /// starting value when unset.
  int get splitDurationMs {
    final stored = _prefs.getInt(PreferenceKeys.splitDurationMs);
    if (stored == null || stored <= 0) {
      return PreferenceDefaults.splitDurationMs;
    }
    return stored;
  }

  Future<void> setSplitDurationMs(int durationMs) {
    if (durationMs <= 0) {
      throw ArgumentError.value(durationMs, 'durationMs', 'Must be positive');
    }
    return _prefs.setInt(PreferenceKeys.splitDurationMs, durationMs);
  }

  bool get keepScreenOnDuringRecording {
    return _prefs.getBool(PreferenceKeys.keepScreenOnDuringRecording) ??
        PreferenceDefaults.keepScreenOnDuringRecording;
  }

  Future<void> setKeepScreenOnDuringRecording(bool value) {
    return _prefs.setBool(PreferenceKeys.keepScreenOnDuringRecording, value);
  }

  String get accentColorHex {
    final stored = _prefs.getString(PreferenceKeys.accentColorHex);
    if (stored == null || !_isHexColor(stored)) {
      return PreferenceDefaults.accentColorHex;
    }
    return stored.toUpperCase();
  }

  Future<void> setAccentColorHex(String hex) {
    final normalized = hex.startsWith('#') ? hex : '#$hex';
    if (!_isHexColor(normalized)) {
      throw ArgumentError.value(hex, 'hex', 'Expected #RRGGBB');
    }
    return _prefs.setString(
      PreferenceKeys.accentColorHex,
      normalized.toUpperCase(),
    );
  }
}

final _hexColor = RegExp(r'^#[0-9A-Fa-f]{6}$');

bool _isHexColor(String value) => _hexColor.hasMatch(value);
