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

/// Chrome review target: recording stays Android-only.
class UnavailableRecordingGateway implements RecordingGateway {
  const UnavailableRecordingGateway();

  @override
  Stream<RecordingSnapshot> snapshots() => const Stream.empty();

  @override
  Future<bool> hasFineLocationPermission() async => false;

  @override
  Future<RecordingSnapshot> start(ActivityType type) {
    throw UnsupportedError('Recording is available on Android');
  }

  @override
  Future<RecordingSnapshot> pause() {
    throw UnsupportedError('Recording is available on Android');
  }

  @override
  Future<RecordingSnapshot> resume() {
    throw UnsupportedError('Recording is available on Android');
  }

  @override
  Future<String> stop() {
    throw UnsupportedError('Recording is available on Android');
  }

  @override
  Future<void> discard() async {}

  @override
  Future<RecordingSnapshot?> recover() async => null;

  @override
  Future<RecordingSnapshot> currentSnapshot() async => RecordingSnapshot.idle();
}
