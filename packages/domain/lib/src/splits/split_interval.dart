/// Split bucket size. Distance is meters; time is moving milliseconds.
sealed class SplitInterval {
  const SplitInterval();

  const factory SplitInterval.distance(double meters) = DistanceSplitInterval;

  const factory SplitInterval.time(int movingMs) = TimeSplitInterval;
}

final class DistanceSplitInterval extends SplitInterval {
  const DistanceSplitInterval(this.meters);

  final double meters;
}

final class TimeSplitInterval extends SplitInterval {
  const TimeSplitInterval(this.movingMs);

  final int movingMs;
}

/// Walk axis for split computation.
///
/// [timePerDistance] walks cumulative distance and reports duration and pace
/// for each distance bucket. [distancePerTime] walks moving time and reports
/// distance covered in each time bucket.
enum SplitDirection {
  timePerDistance,
  distancePerTime,
}
