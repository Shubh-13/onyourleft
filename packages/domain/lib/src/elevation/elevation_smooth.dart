/// Altitude changes smaller than this are treated as GPS noise.
const double elevationNoiseThresholdMeters = 3;

/// Median window used to flatten GPS altitude spikes on the detail graph.
const int elevationSmoothWindow = 11;

/// Moving-average window applied after the median filter.
const int elevationAverageWindow = 15;

/// Smooths a noisy altitude series for display and gain/loss.
///
/// A median filter removes spikes. Two moving-average passes then flatten
/// GPS altitude that keeps jumping between nearby values. The plotted series
/// moves only when the change from the last plotted altitude is at least
/// [elevationNoiseThresholdMeters].
List<double> smoothElevationSeries(List<double> altitudes) {
  if (altitudes.isEmpty) {
    return const [];
  }
  final median = _medianFilter(altitudes, elevationSmoothWindow);
  final averaged = _movingAverage(
    _movingAverage(median, elevationAverageWindow),
    elevationAverageWindow,
  );
  final smoothed = <double>[];
  double? plotted;
  for (final altitude in averaged) {
    if (!altitude.isFinite) {
      continue;
    }
    if (plotted == null) {
      plotted = altitude;
      smoothed.add(altitude);
      continue;
    }
    if ((altitude - plotted).abs() >= elevationNoiseThresholdMeters) {
      plotted = altitude;
    }
    smoothed.add(plotted);
  }
  return smoothed;
}

List<double> _medianFilter(List<double> values, int window) {
  if (values.length < 3 || window < 3) {
    return List<double>.from(values);
  }
  final radius = window ~/ 2;
  return [
    for (var i = 0; i < values.length; i++)
      _median(
        values.sublist(
          i - radius < 0 ? 0 : i - radius,
          i + radius + 1 > values.length ? values.length : i + radius + 1,
        ),
      ),
  ];
}

List<double> _movingAverage(List<double> values, int window) {
  if (values.length < 3 || window < 3) {
    return List<double>.from(values);
  }
  final radius = window ~/ 2;
  return [
    for (var i = 0; i < values.length; i++)
      _mean(
        values.sublist(
          i - radius < 0 ? 0 : i - radius,
          i + radius + 1 > values.length ? values.length : i + radius + 1,
        ),
      ),
  ];
}

double _median(List<double> values) {
  final sorted = List<double>.from(values)..sort();
  final mid = sorted.length ~/ 2;
  if (sorted.length.isOdd) {
    return sorted[mid];
  }
  return (sorted[mid - 1] + sorted[mid]) / 2;
}

double _mean(List<double> values) {
  var sum = 0.0;
  for (final value in values) {
    sum += value;
  }
  return sum / values.length;
}
