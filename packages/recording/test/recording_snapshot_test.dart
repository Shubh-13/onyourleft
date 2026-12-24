import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recording/recording.dart';

void main() {
  test('parses a compact snapshot without a track array', () {
    final snapshot = RecordingSnapshot.fromMap(<Object?, Object?>{
      'status': 'RECORDING',
      'movingDurationMs': 12000,
      'distanceMeters': 42.5,
      'gpsLocked': true,
      'activityId': 'abc',
      'type': 'RUN',
      'lastLatitude': 12.97,
      'lastLongitude': 77.59,
      'latestSample': <Object?, Object?>{
        'sequence': 3,
        'segmentIndex': 0,
        'timestampEpochMs': 1000,
        'elapsedRealtimeNanos': 1000000000,
        'movingElapsedMs': 12000,
        'latitude': 12.97,
        'longitude': 77.59,
        'distanceDeltaMeters': 3.2,
        'cumulativeDistanceMeters': 42.5,
        'altitudeMeters': 900.0,
        'horizontalAccuracyMeters': 8.0,
        'speedMps': 3.1,
        'bearingDeg': 12.0,
      },
    });

    expect(snapshot.status, RecordingStatus.recording);
    expect(snapshot.movingDurationMs, 12000);
    expect(snapshot.distanceMeters, 42.5);
    expect(snapshot.gpsLocked, isTrue);
    expect(snapshot.activityId, 'abc');
    expect(snapshot.type, ActivityType.run);
    expect(snapshot.lastLatitude, 12.97);
    expect(snapshot.latestSample?.sequence, 3);
    expect(snapshot.latestSample?.cumulativeDistanceMeters, 42.5);
    expect(snapshot.isActive, isTrue);
  });

  test('idle snapshot has no sample or coordinate', () {
    final snapshot = RecordingSnapshot.fromMap(<Object?, Object?>{
      'status': 'IDLE',
      'movingDurationMs': 0,
      'distanceMeters': 0,
      'gpsLocked': false,
    });
    expect(snapshot.status, RecordingStatus.idle);
    expect(snapshot.latestSample, isNull);
    expect(snapshot.lastLatitude, isNull);
    expect(snapshot.isActive, isFalse);
  });

  test('numeric ints encoded as doubles still parse', () {
    final snapshot = RecordingSnapshot.fromMap(<Object?, Object?>{
      'status': 'PAUSED',
      'movingDurationMs': 5.0,
      'distanceMeters': 1,
      'gpsLocked': false,
    });
    expect(snapshot.movingDurationMs, 5);
    expect(snapshot.distanceMeters, 1.0);
    expect(snapshot.status, RecordingStatus.paused);
  });
}
