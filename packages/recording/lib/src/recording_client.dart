import 'package:domain/domain.dart';
import 'package:flutter/services.dart';

import 'recording_failures.dart';
import 'recording_snapshot.dart';

const String recordingMethodChannelName = 'app.onyourleft.recording/methods';
const String recordingEventChannelName = 'app.onyourleft.recording/events';

/// Dart client for the Android recording service.
///
/// Later UI calls this API. Commands go through a [MethodChannel]. Live
/// metrics arrive as fixed-size snapshots on an [EventChannel].
class RecordingClient {
  RecordingClient({
    MethodChannel? methods,
    EventChannel? events,
  })  : _methods = methods ?? const MethodChannel(recordingMethodChannelName),
        _events = events ?? const EventChannel(recordingEventChannelName);

  final MethodChannel _methods;
  final EventChannel _events;

  Stream<RecordingSnapshot>? _snapshots;

  /// Live snapshots. Events are dropped by native code when nothing is
  /// listening; this stream does not reconstruct missed points. Reload the
  /// track from Drift after the UI returns.
  Stream<RecordingSnapshot> snapshots() {
    return _snapshots ??= _events.receiveBroadcastStream().map((event) {
      if (event is! Map) {
        throw const FormatException('Snapshot event must be a map.');
      }
      return RecordingSnapshot.fromMap(Map<Object?, Object?>.from(event));
    });
  }

  Future<bool> hasFineLocationPermission() async {
    final granted = await _invoke<bool>('hasFineLocationPermission');
    return granted ?? false;
  }

  Future<RecordingSnapshot> start(ActivityType type) {
    return _snapshotCommand('start', <String, Object?>{
      'type': type.storageValue,
    });
  }

  Future<RecordingSnapshot> pause() => _snapshotCommand('pause');

  Future<RecordingSnapshot> resume() => _snapshotCommand('resume');

  /// Finalizes the active session from persisted samples and returns its id.
  Future<String> stop() async {
    final result = await _invoke<Object?>('stop');
    if (result is String && result.isNotEmpty) {
      return result;
    }
    if (result is Map) {
      final id = result['activityId'];
      if (id is String && id.isNotEmpty) {
        return id;
      }
    }
    throw const RecordingStateException('Stop did not return an activity id.');
  }

  Future<void> discard() async {
    await _invoke<void>('discard');
  }

  /// Restores an in-progress session. A live in-process session is left
  /// unchanged. After process death or reboot the session is restored as
  /// paused and GPS is not started. Returns null when idle.
  Future<RecordingSnapshot?> recover() async {
    final result = await _invoke<Object?>('recover');
    if (result == null) {
      return null;
    }
    if (result is Map) {
      return RecordingSnapshot.fromMap(Map<Object?, Object?>.from(result));
    }
    throw const FormatException('Recover result must be a snapshot map.');
  }

  Future<RecordingSnapshot> currentSnapshot() {
    return _snapshotCommand('currentSnapshot');
  }

  Future<RecordingSnapshot> _snapshotCommand(
    String method, [
    Map<String, Object?>? arguments,
  ]) async {
    final result = await _invoke<Object?>(method, arguments);
    if (result is Map) {
      return RecordingSnapshot.fromMap(Map<Object?, Object?>.from(result));
    }
    throw FormatException('$method did not return a snapshot map.');
  }

  Future<T?> _invoke<T>(String method, [Map<String, Object?>? arguments]) async {
    try {
      return await _methods.invokeMethod<T>(method, arguments);
    } on MissingPluginException {
      throw const RecordingUnavailableException();
    } on PlatformException catch (error) {
      throw recordingExceptionFromCode(error.code, error.message);
    }
  }
}
