import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recording/recording.dart';

import '../bootstrap/app_bootstrap.dart';
import '../recording/permission_gateway.dart';
import '../recording/recording_gateway.dart';
import '../recording/wakelock_gateway.dart';
import '../ui/theme/accent.dart';

final appServicesProvider = Provider<AppServices>((ref) {
  throw StateError('appServicesProvider must be overridden');
});

final databaseProvider = Provider<ActivityDatabase>((ref) {
  return ref.watch(appServicesProvider).database;
});

final preferencesProvider = Provider<ActivityPreferences>((ref) {
  return ref.watch(appServicesProvider).preferences;
});

final recordingGatewayProvider = Provider<RecordingGateway>((ref) {
  return ref.watch(appServicesProvider).recording;
});

final permissionGatewayProvider = Provider<PermissionGateway>((ref) {
  return ref.watch(appServicesProvider).permissions;
});

final wakelockGatewayProvider = Provider<WakelockGateway>((ref) {
  return ref.watch(appServicesProvider).wakelock;
});

final activityRepositoryProvider = Provider<ActivityRepository>((ref) {
  return ActivityRepository(ref.watch(databaseProvider));
});

final sampleRepositoryProvider = Provider<SampleRepository>((ref) {
  return SampleRepository(ref.watch(databaseProvider));
});

final heartRateRepositoryProvider = Provider<HeartRateRepository>((ref) {
  return HeartRateRepository(ref.watch(databaseProvider));
});

class PrefsController extends Notifier<int> {
  @override
  int build() => 0;

  ActivityPreferences get _prefs => ref.read(preferencesProvider);

  UnitSystem get units => _prefs.unitSystem;
  SplitKind get splitKind => _prefs.splitKind;
  double get splitDistanceMeters => _prefs.splitDistanceMeters;
  int get splitDurationMs => _prefs.splitDurationMs;
  bool get keepScreenOn => _prefs.keepScreenOnDuringRecording;
  String get accentHex => _prefs.accentColorHex;

  Future<void> setUnits(UnitSystem value) async {
    await _prefs.setUnitSystem(value);
    state++;
  }

  Future<void> setSplitKind(SplitKind value) async {
    await _prefs.setSplitKind(value);
    state++;
  }

  Future<void> setSplitDistanceMeters(double meters) async {
    await _prefs.setSplitDistanceMeters(meters);
    state++;
  }

  Future<void> setSplitDurationMs(int durationMs) async {
    await _prefs.setSplitDurationMs(durationMs);
    state++;
  }

  Future<void> setKeepScreenOn(bool value) async {
    await _prefs.setKeepScreenOnDuringRecording(value);
    state++;
  }

  Future<void> setAccentHex(String hex) async {
    await _prefs.setAccentColorHex(hex);
    state++;
  }
}

final prefsControllerProvider =
    NotifierProvider<PrefsController, int>(PrefsController.new);

final accentColorProvider = Provider<Color>((ref) {
  ref.watch(prefsControllerProvider);
  return parseHexColor(ref.read(prefsControllerProvider.notifier).accentHex) ??
      defaultAccent;
});

class SessionController extends Notifier<RecordingSnapshot> {
  var _openedRecoveredLive = false;

  @override
  RecordingSnapshot build() => RecordingSnapshot.idle();

  Future<RecordingSnapshot?> recoverIfPermitted() async {
    if (state.isActive) {
      return state;
    }
    try {
      final permissions = await ref.read(permissionGatewayProvider).current();
      if (!permissions.hasLocationGrant) {
        return null;
      }
      final recovered = await ref.read(recordingGatewayProvider).recover();
      state = recovered ?? RecordingSnapshot.idle();
      return recovered;
    } catch (_) {
      return state.isActive ? state : null;
    }
  }

  /// Opens recovered live recording once so Close can stay on home.
  bool takeRecoveredLiveOpen() {
    if (state.status != RecordingStatus.recording || _openedRecoveredLive) {
      return false;
    }
    _openedRecoveredLive = true;
    return true;
  }

  void apply(RecordingSnapshot snapshot) {
    state = snapshot;
    if (!snapshot.isActive) {
      _openedRecoveredLive = false;
    }
  }

  void clear() {
    _openedRecoveredLive = false;
    state = RecordingSnapshot.idle();
  }
}

final sessionControllerProvider =
    NotifierProvider<SessionController, RecordingSnapshot>(SessionController.new);

final recentsProvider = FutureProvider<List<Activity>>((ref) {
  ref.watch(historyEpochProvider);
  return ref.watch(activityRepositoryProvider).listCompletedRecents(limit: 20);
});

final completedActivitiesProvider = FutureProvider<List<Activity>>((ref) {
  ref.watch(historyEpochProvider);
  return ref.watch(activityRepositoryProvider).listCompletedRecents(limit: 500);
});

class HistoryEpoch extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}

final historyEpochProvider =
    NotifierProvider<HistoryEpoch, int>(HistoryEpoch.new);

final permissionSnapshotProvider = FutureProvider<PermissionSnapshot>((ref) {
  return ref.watch(permissionGatewayProvider).current();
});
