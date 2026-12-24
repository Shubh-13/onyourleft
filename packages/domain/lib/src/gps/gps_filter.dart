import '../geo/haversine.dart';
import '../models/activity_type.dart';
import '../models/gps_fix.dart';

/// Accuracy required to acquire the first lock, in meters.
const double gpsLockAccuracyMeters = 20;

/// After lock, fixes worse than this accuracy are rejected, in meters.
const double gpsMaxAccuracyMeters = 25;

/// Implied-speed ceiling for a run, in meters per second.
const double gpsMaxRunSpeedMps = 12;

/// Implied-speed ceiling for a walk, in meters per second.
const double gpsMaxWalkSpeedMps = 6;

/// Consecutive accurate fixes required before the first lock.
const int gpsWarmupFixCount = 3;

/// Maximum spread of the warmup cluster, in meters.
const double gpsWarmupClusterMeters = 20;

/// Why a GPS fix was dropped. Rejected fixes are not stored.
enum GpsRejectReason {
  mock,
  invalid,
  stale,
  unlocked,
  accuracy,
  speed,
}

/// Result of considering one GPS-provider fix.
class GpsFilterDecision {
  const GpsFilterDecision.accepted()
      : accepted = true,
        reason = null;

  const GpsFilterDecision.rejected(this.reason) : accepted = false;

  final bool accepted;
  final GpsRejectReason? reason;
}

/// GPS-only sample filter. The Android recording service reimplements these
/// same rules. Network and fused providers are out of scope.
///
/// Rules:
/// - Drop mock locations.
/// - Drop invalid or stale timestamps / monotonic clocks.
/// - Ignore fixes until accuracy ≤ 20 m, then wait until a short cluster of
///   those fixes agrees within [gpsWarmupClusterMeters]. Early GPS often
///   wanders even after the first accurate-looking fix.
/// - After lock, reject accuracy > 25 m.
/// - Reject implied speed above 12 m/s for run or 6 m/s for walk.
class GpsFilter {
  GpsFilter({required this.activityType});

  final ActivityType activityType;

  bool _locked = false;
  GpsFix? _lastAccepted;
  final List<GpsFix> _warmup = [];

  bool get isLocked => _locked;
  GpsFix? get lastAccepted => _lastAccepted;

  double get maxImpliedSpeedMps => switch (activityType) {
        ActivityType.run => gpsMaxRunSpeedMps,
        ActivityType.walk => gpsMaxWalkSpeedMps,
      };

  void reset() {
    _locked = false;
    _lastAccepted = null;
    _warmup.clear();
  }

  GpsFilterDecision consider(GpsFix fix) {
    if (fix.isMock) {
      return const GpsFilterDecision.rejected(GpsRejectReason.mock);
    }
    if (!_isValidFix(fix)) {
      return const GpsFilterDecision.rejected(GpsRejectReason.invalid);
    }
    if (_isStale(fix)) {
      return const GpsFilterDecision.rejected(GpsRejectReason.stale);
    }

    final accuracy = fix.horizontalAccuracyMeters;
    if (!_locked) {
      if (accuracy == null || accuracy > gpsLockAccuracyMeters) {
        _warmup.clear();
        return const GpsFilterDecision.rejected(GpsRejectReason.unlocked);
      }
      _warmup.add(fix);
      if (_warmup.length > gpsWarmupFixCount) {
        _warmup.removeAt(0);
      }
      if (!_warmupClustered()) {
        return const GpsFilterDecision.rejected(GpsRejectReason.unlocked);
      }
      _warmup.clear();
    } else if (accuracy == null || accuracy > gpsMaxAccuracyMeters) {
      return const GpsFilterDecision.rejected(GpsRejectReason.accuracy);
    }

    final previous = _lastAccepted;
    if (previous != null) {
      final implied = impliedSpeedMps(previous, fix);
      if (implied > maxImpliedSpeedMps) {
        return const GpsFilterDecision.rejected(GpsRejectReason.speed);
      }
    }

    _locked = true;
    _lastAccepted = fix;
    return const GpsFilterDecision.accepted();
  }

  bool _warmupClustered() {
    if (_warmup.length < gpsWarmupFixCount) {
      return false;
    }
    for (var i = 0; i < _warmup.length; i++) {
      for (var j = i + 1; j < _warmup.length; j++) {
        final distance = haversineMeters(
          latitude1: _warmup[i].latitude,
          longitude1: _warmup[i].longitude,
          latitude2: _warmup[j].latitude,
          longitude2: _warmup[j].longitude,
        );
        if (distance > gpsWarmupClusterMeters) {
          return false;
        }
      }
    }
    return true;
  }

  bool _isStale(GpsFix fix) {
    final previous = _lastAccepted ?? (_warmup.isEmpty ? null : _warmup.last);
    if (previous == null) {
      return false;
    }
    if (fix.timestampEpochMs <= previous.timestampEpochMs) {
      return true;
    }
    if (fix.elapsedRealtimeNanos <= previous.elapsedRealtimeNanos) {
      return true;
    }
    return false;
  }
}

/// Implied speed from consecutive accepted coordinates, using the monotonic
/// clock when it advances and wall time otherwise.
double impliedSpeedMps(GpsFix previous, GpsFix current) {
  final distance = haversineMeters(
    latitude1: previous.latitude,
    longitude1: previous.longitude,
    latitude2: current.latitude,
    longitude2: current.longitude,
  );
  final dtSeconds = _deltaSeconds(previous, current);
  if (dtSeconds <= 0) {
    return double.infinity;
  }
  return distance / dtSeconds;
}

bool _isValidFix(GpsFix fix) {
  if (!fix.latitude.isFinite || !fix.longitude.isFinite) {
    return false;
  }
  if (fix.latitude < -90 || fix.latitude > 90) {
    return false;
  }
  if (fix.longitude < -180 || fix.longitude > 180) {
    return false;
  }
  final accuracy = fix.horizontalAccuracyMeters;
  if (accuracy != null && (!accuracy.isFinite || accuracy < 0)) {
    return false;
  }
  return true;
}

double _deltaSeconds(GpsFix previous, GpsFix current) {
  final nanos = current.elapsedRealtimeNanos - previous.elapsedRealtimeNanos;
  if (nanos > 0) {
    return nanos / 1e9;
  }
  final ms = current.timestampEpochMs - previous.timestampEpochMs;
  return ms / 1000;
}
