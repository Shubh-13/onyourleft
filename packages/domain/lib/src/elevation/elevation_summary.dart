import '../models/location_sample.dart';

/// Altitude changes smaller than this are treated as GPS noise.
const double elevationNoiseThresholdMeters = 3;

/// Elevation gain and loss derived from altitude samples.
class ElevationSummary {
  const ElevationSummary({
    required this.hasElevationData,
    this.gainMeters,
    this.lossMeters,
  });

  const ElevationSummary.none()
      : hasElevationData = false,
        gainMeters = null,
        lossMeters = null;

  final bool hasElevationData;
  final double? gainMeters;
  final double? lossMeters;
}

/// Gain/loss from altitude samples with a 3 m noise threshold.
///
/// The last accepted altitude moves only when the change from that reference
/// is at least [elevationNoiseThresholdMeters]. Samples without altitude are
/// skipped. If no altitude samples exist, gain and loss stay null.
ElevationSummary computeElevationSummary(List<LocationSample> samples) {
  double? reference;
  var gain = 0.0;
  var loss = 0.0;
  var sawAltitude = false;

  for (final sample in samples) {
    final altitude = sample.altitudeMeters;
    if (altitude == null || !altitude.isFinite) {
      continue;
    }
    sawAltitude = true;
    if (reference == null) {
      reference = altitude;
      continue;
    }
    final delta = altitude - reference;
    if (delta >= elevationNoiseThresholdMeters) {
      gain += delta;
      reference = altitude;
    } else if (delta <= -elevationNoiseThresholdMeters) {
      loss += -delta;
      reference = altitude;
    }
  }

  if (!sawAltitude) {
    return const ElevationSummary.none();
  }
  return ElevationSummary(
    hasElevationData: true,
    gainMeters: gain,
    lossMeters: loss,
  );
}
