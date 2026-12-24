import 'package:domain/domain.dart';

String formatDurationMs(int durationMs) {
  final totalSeconds = (durationMs / 1000).floor().clamp(0, 1 << 31);
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;
  final mm = minutes.toString().padLeft(2, '0');
  final ss = seconds.toString().padLeft(2, '0');
  if (hours > 0) {
    return '$hours:$mm:$ss';
  }
  return '$mm:$ss';
}

String formatCompactDurationMs(int durationMs) {
  final totalMinutes = (durationMs / 60000).floor();
  final hours = totalMinutes ~/ 60;
  final minutes = totalMinutes % 60;
  if (hours > 0) {
    return '${hours}h ${minutes}m';
  }
  return '${minutes}m';
}

String distanceUnitLabel(UnitSystem units) =>
    units == UnitSystem.metric ? 'km' : 'mi';

String paceUnitLabel(UnitSystem units) =>
    units == UnitSystem.metric ? '/km' : '/mi';

String elevationUnitLabel(UnitSystem units) =>
    units == UnitSystem.metric ? 'm' : 'ft';

String formatDistance(double meters, UnitSystem units, {int fractionDigits = 2}) {
  return displayDistanceMeters(meters, units).toStringAsFixed(fractionDigits);
}

String formatPace(double? secPerKm, UnitSystem units) {
  final display = displayPaceSecPerKm(secPerKm, units);
  if (display == null || !display.isFinite || display <= 0) {
    return '—';
  }
  final total = display.round();
  final minutes = total ~/ 60;
  final seconds = (total % 60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

String formatElevation(double? meters, UnitSystem units) {
  if (meters == null) {
    return '—';
  }
  return '${displayElevationMeters(meters, units).round()} ${elevationUnitLabel(units)}';
}

String activityTypeLabel(ActivityType type) =>
    type == ActivityType.run ? 'Run' : 'Walk';

String activityDisplayTitle(Activity activity) {
  final title = activity.title?.trim();
  if (title != null && title.isNotEmpty) {
    return title;
  }
  return activityTypeLabel(activity.type);
}

String defaultActivityTitle(ActivityType type, int startedAtEpochMs) {
  final hour = DateTime.fromMillisecondsSinceEpoch(startedAtEpochMs).hour;
  final part = hour < 12
      ? 'Morning'
      : hour < 17
          ? 'Afternoon'
          : 'Evening';
  return '$part ${type == ActivityType.run ? 'run' : 'walk'}';
}

String formatWhen(int epochMs) {
  final when = DateTime.fromMillisecondsSinceEpoch(epochMs);
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(when.year, when.month, when.day);
  final time = _clock(when);
  if (day == today) {
    return 'Today · $time';
  }
  if (day == today.subtract(const Duration(days: 1))) {
    return 'Yesterday · $time';
  }
  return '${_monthDay(when)} · $time';
}

String formatMonthTitle(DateTime month) {
  const names = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  return names[month.month - 1];
}

String _clock(DateTime when) {
  final hour = when.hour % 12 == 0 ? 12 : when.hour % 12;
  final minute = when.minute.toString().padLeft(2, '0');
  final suffix = when.hour >= 12 ? 'PM' : 'AM';
  return '$hour:$minute $suffix';
}

String _monthDay(DateTime when) {
  const names = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${names[when.month - 1]} ${when.day}';
}
