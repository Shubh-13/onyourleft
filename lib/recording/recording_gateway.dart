import 'package:domain/domain.dart';
import 'package:recording/recording.dart';

/// UI-facing recording commands. Screens never talk to LocationManager.
abstract class RecordingGateway {
  Stream<RecordingSnapshot> snapshots();
  Future<bool> hasFineLocationPermission();
  Future<RecordingSnapshot> start(ActivityType type);
  Future<RecordingSnapshot> pause();
  Future<RecordingSnapshot> resume();
  Future<String> stop();
  Future<void> discard();
  Future<RecordingSnapshot?> recover();
  Future<RecordingSnapshot> currentSnapshot();
}

class PluginRecordingGateway implements RecordingGateway {
  PluginRecordingGateway([RecordingClient? client])
      : _client = client ?? RecordingClient();

  final RecordingClient _client;

  @override
  Stream<RecordingSnapshot> snapshots() => _client.snapshots();

  @override
  Future<bool> hasFineLocationPermission() async {
    try {
      return await _client.hasFineLocationPermission();
    } on RecordingUnavailableException {
      return false;
    }
  }

  @override
  Future<RecordingSnapshot> start(ActivityType type) => _client.start(type);

  @override
  Future<RecordingSnapshot> pause() => _client.pause();

  @override
  Future<RecordingSnapshot> resume() => _client.resume();

  @override
  Future<String> stop() => _client.stop();

  @override
  Future<void> discard() => _client.discard();

  @override
  Future<RecordingSnapshot?> recover() async {
    try {
      return await _client.recover();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<RecordingSnapshot> currentSnapshot() async {
    try {
      return await _client.currentSnapshot();
    } on RecordingUnavailableException {
      return RecordingSnapshot.idle();
    }
  }
}
