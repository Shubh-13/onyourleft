import 'dart:async';

import 'package:domain/domain.dart';
import 'package:onyourleft/recording/permission_gateway.dart';
import 'package:onyourleft/recording/recording_gateway.dart';
import 'package:recording/recording.dart';

class FakeRecordingGateway implements RecordingGateway {
  FakeRecordingGateway({RecordingSnapshot? snapshot})
      : snapshot = snapshot ?? RecordingSnapshot.idle();

  RecordingSnapshot snapshot;
  int recoverCalls = 0;
  Object? recoverError;
  final _controller = StreamController<RecordingSnapshot>.broadcast();

  @override
  Stream<RecordingSnapshot> snapshots() => _controller.stream;

  @override
  Future<bool> hasFineLocationPermission() async => true;

  @override
  Future<RecordingSnapshot> start(ActivityType type) async {
    snapshot = RecordingSnapshot(
      status: RecordingStatus.recording,
      movingDurationMs: 0,
      distanceMeters: 0,
      gpsLocked: false,
      activityId: 'live-1',
      type: type,
    );
    _controller.add(snapshot);
    return snapshot;
  }

  @override
  Future<RecordingSnapshot> pause() async {
    snapshot = RecordingSnapshot(
      status: RecordingStatus.paused,
      movingDurationMs: snapshot.movingDurationMs,
      distanceMeters: snapshot.distanceMeters,
      gpsLocked: snapshot.gpsLocked,
      activityId: snapshot.activityId,
      type: snapshot.type,
    );
    return snapshot;
  }

  @override
  Future<RecordingSnapshot> resume() async {
    snapshot = RecordingSnapshot(
      status: RecordingStatus.recording,
      movingDurationMs: snapshot.movingDurationMs,
      distanceMeters: snapshot.distanceMeters,
      gpsLocked: snapshot.gpsLocked,
      activityId: snapshot.activityId,
      type: snapshot.type,
    );
    return snapshot;
  }

  @override
  Future<String> stop() async {
    final id = snapshot.activityId ?? 'live-1';
    snapshot = RecordingSnapshot.idle();
    return id;
  }

  @override
  Future<void> discard() async {
    snapshot = RecordingSnapshot.idle();
  }

  @override
  Future<RecordingSnapshot?> recover() async {
    recoverCalls++;
    final error = recoverError;
    if (error != null) {
      throw error;
    }
    return snapshot.isActive ? snapshot : null;
  }

  @override
  Future<RecordingSnapshot> currentSnapshot() async => snapshot;
}

class FakePermissionGateway implements PermissionGateway {
  FakePermissionGateway({
    this.location = LocationReadiness.ready,
    this.grantOnRequest = true,
  });

  LocationReadiness location;
  bool notificationsGranted = true;
  final bool grantOnRequest;

  @override
  Future<PermissionSnapshot> current() async {
    return PermissionSnapshot(
      location: location,
      notificationsGranted: notificationsGranted,
    );
  }

  @override
  Future<PermissionSnapshot> requestForRecording() async {
    if (grantOnRequest) {
      location = LocationReadiness.ready;
    }
    return current();
  }
}
