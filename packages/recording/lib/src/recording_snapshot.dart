import 'package:domain/domain.dart';

/// Live recording status. Distinct from stored [ActivityStatus] because a
/// finished or missing session is idle on the event channel.
enum RecordingStatus {
  idle,
  recording,
  paused,
  finalizing;

  static RecordingStatus fromWire(String? value) {
    return switch (value) {
      'RECORDING' => RecordingStatus.recording,
      'PAUSED' => RecordingStatus.paused,
      'FINALIZING' => RecordingStatus.finalizing,
      _ => RecordingStatus.idle,
    };
  }

  String get wireValue => switch (this) {
        RecordingStatus.idle => 'IDLE',
        RecordingStatus.recording => 'RECORDING',
        RecordingStatus.paused => 'PAUSED',
        RecordingStatus.finalizing => 'FINALIZING',
      };
}

/// Latest accepted GPS sample included in a snapshot. Fixed-size.
class RecordingSampleSnapshot {
  const RecordingSampleSnapshot({
    required this.sequence,
    required this.segmentIndex,
    required this.timestampEpochMs,
    required this.elapsedRealtimeNanos,
    required this.movingElapsedMs,
    required this.latitude,
    required this.longitude,
    required this.distanceDeltaMeters,
    required this.cumulativeDistanceMeters,
    this.altitudeMeters,
    this.horizontalAccuracyMeters,
    this.speedMps,
    this.bearingDeg,
  });

  final int sequence;
  final int segmentIndex;
  final int timestampEpochMs;
  final int elapsedRealtimeNanos;
  final int movingElapsedMs;
  final double latitude;
  final double longitude;
  final double distanceDeltaMeters;
  final double cumulativeDistanceMeters;
  final double? altitudeMeters;
  final double? horizontalAccuracyMeters;
  final double? speedMps;
  final double? bearingDeg;

  factory RecordingSampleSnapshot.fromMap(Map<Object?, Object?> map) {
    return RecordingSampleSnapshot(
      sequence: _asInt(map['sequence']),
      segmentIndex: _asInt(map['segmentIndex']),
      timestampEpochMs: _asInt(map['timestampEpochMs']),
      elapsedRealtimeNanos: _asInt(map['elapsedRealtimeNanos']),
      movingElapsedMs: _asInt(map['movingElapsedMs']),
      latitude: _asDouble(map['latitude']),
      longitude: _asDouble(map['longitude']),
      distanceDeltaMeters: _asDouble(map['distanceDeltaMeters']),
      cumulativeDistanceMeters: _asDouble(map['cumulativeDistanceMeters']),
      altitudeMeters: _asDoubleOrNull(map['altitudeMeters']),
      horizontalAccuracyMeters: _asDoubleOrNull(map['horizontalAccuracyMeters']),
      speedMps: _asDoubleOrNull(map['speedMps']),
      bearingDeg: _asDoubleOrNull(map['bearingDeg']),
    );
  }
}

/// Compact live snapshot. Never carries the historical track.
class RecordingSnapshot {
  const RecordingSnapshot({
    required this.status,
    required this.movingDurationMs,
    required this.distanceMeters,
    required this.gpsLocked,
    this.activityId,
    this.type,
    this.lastLatitude,
    this.lastLongitude,
    this.latestSample,
  });

  final RecordingStatus status;
  final int movingDurationMs;
  final double distanceMeters;
  final bool gpsLocked;
  final String? activityId;
  final ActivityType? type;
  final double? lastLatitude;
  final double? lastLongitude;
  final RecordingSampleSnapshot? latestSample;

  bool get isActive =>
      status == RecordingStatus.recording || status == RecordingStatus.paused;

  factory RecordingSnapshot.idle() {
    return const RecordingSnapshot(
      status: RecordingStatus.idle,
      movingDurationMs: 0,
      distanceMeters: 0,
      gpsLocked: false,
    );
  }

  factory RecordingSnapshot.fromMap(Map<Object?, Object?> map) {
    final sampleRaw = map['latestSample'];
    return RecordingSnapshot(
      status: RecordingStatus.fromWire(map['status'] as String?),
      movingDurationMs: _asInt(map['movingDurationMs']),
      distanceMeters: _asDouble(map['distanceMeters']),
      gpsLocked: map['gpsLocked'] == true,
      activityId: map['activityId'] as String?,
      type: _typeFromWire(map['type'] as String?),
      lastLatitude: _asDoubleOrNull(map['lastLatitude']),
      lastLongitude: _asDoubleOrNull(map['lastLongitude']),
      latestSample: sampleRaw is Map
          ? RecordingSampleSnapshot.fromMap(
              Map<Object?, Object?>.from(sampleRaw),
            )
          : null,
    );
  }
}

ActivityType? _typeFromWire(String? value) {
  return switch (value) {
    'RUN' => ActivityType.run,
    'WALK' => ActivityType.walk,
    _ => null,
  };
}

int _asInt(Object? value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  throw FormatException('Expected int, got $value');
}

double _asDouble(Object? value) {
  if (value is double) {
    return value;
  }
  if (value is num) {
    return value.toDouble();
  }
  throw FormatException('Expected double, got $value');
}

double? _asDoubleOrNull(Object? value) {
  if (value == null) {
    return null;
  }
  return _asDouble(value);
}
