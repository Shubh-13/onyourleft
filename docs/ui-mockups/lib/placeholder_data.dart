class ActivitySummary {
  const ActivitySummary({
    required this.id,
    required this.type,
    required this.title,
    required this.whenLabel,
    required this.day,
    required this.distanceKm,
    required this.durationLabel,
    required this.paceLabel,
    required this.elevationM,
    required this.hasHeartRate,
    this.avgHeartRate,
  });

  final String id;
  final String type;
  final String title;
  final String whenLabel;
  final int day;
  final double distanceKm;
  final String durationLabel;
  final String paceLabel;
  final int? elevationM;
  final bool hasHeartRate;
  final int? avgHeartRate;
}

const placeholderActivities = <ActivitySummary>[
  ActivitySummary(
    id: 'a1',
    type: 'Run',
    title: 'Morning run',
    whenLabel: 'Today · 6:42 AM',
    day: 23,
    distanceKm: 5.24,
    durationLabel: '28:16',
    paceLabel: '5:24 /km',
    elevationM: 46,
    hasHeartRate: false,
  ),
  ActivitySummary(
    id: 'a2',
    type: 'Walk',
    title: 'Evening walk',
    whenLabel: 'Yesterday · 6:10 PM',
    day: 22,
    distanceKm: 2.08,
    durationLabel: '26:40',
    paceLabel: '12:49 /km',
    elevationM: 12,
    hasHeartRate: false,
  ),
  ActivitySummary(
    id: 'a3',
    type: 'Run',
    title: 'Tempo run',
    whenLabel: 'Sun 21 Dec · 7:05 AM',
    day: 21,
    distanceKm: 8.01,
    durationLabel: '41:02',
    paceLabel: '5:07 /km',
    elevationM: 88,
    hasHeartRate: true,
    avgHeartRate: 154,
  ),
  ActivitySummary(
    id: 'a4',
    type: 'Walk',
    title: 'Park loop',
    whenLabel: 'Sat 20 Dec · 9:18 AM',
    day: 20,
    distanceKm: 3.40,
    durationLabel: '42:11',
    paceLabel: '12:24 /km',
    elevationM: null,
    hasHeartRate: false,
  ),
];

ActivitySummary activityById(String id) {
  return placeholderActivities.firstWhere((activity) => activity.id == id);
}
