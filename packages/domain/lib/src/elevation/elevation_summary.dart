import '../models/location_sample.dart';
import 'elevation_smooth.dart';

export 'elevation_smooth.dart' show elevationNoiseThresholdMeters;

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

/// Gain/loss from altitude samples after GPS noise is smoothed.
///
/// Raw altitudes are median-filtered and averaged, then the last accepted
/// altitude moves only when the change from that reference is at least
/// [elevationNoiseThresholdMeters]. Samples without altitude are skipped.
/// If no altitude samples exist, gain and loss stay null.
ElevationSummary computeElevationSummary(List<LocationSample> samples) {
  final altitudes = <double>[
    for (final sample in samples)
      if (sample.altitudeMeters != null && sample.altitudeMeters!.isFinite)
        sample.altitudeMeters!,
  ];
  if (altitudes.isEmpty) {
    return const ElevationSummary.none();
  }

  final smoothed = smoothElevationSeries(altitudes);
  double? reference;
  var gain = 0.0;
  var loss = 0.0;

  for (final altitude in smoothed) {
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

  return ElevationSummary(
    hasElevationData: true,
    gainMeters: gain,
    lossMeters: loss,
  );
}
