import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../state/providers.dart';
import '../format/display_format.dart';
import '../home/activity_tile.dart';
import 'month_grid.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  late DateTime _month;
  late int _selectedDay;
  Future<List<Activity>>? _future;
  int? _loadedEpoch;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _month = DateTime(now.year, now.month);
    _selectedDay = now.day;
  }

  Future<List<Activity>> _load() {
    final start = DateTime(_month.year, _month.month, 1);
    final end = DateTime(_month.year, _month.month + 1, 1);
    return ref.read(activityRepositoryProvider).listCompletedInRange(
          startEpochMs: start.millisecondsSinceEpoch,
          endEpochMs: end.millisecondsSinceEpoch,
        );
  }

  void _reload() {
    _future = _load();
  }

  @override
  Widget build(BuildContext context) {
    final historyEpoch = ref.watch(historyEpochProvider);
    ref.watch(prefsControllerProvider);
    final units = ref.read(prefsControllerProvider.notifier).units;
    if (_future == null || _loadedEpoch != historyEpoch) {
      _loadedEpoch = historyEpoch;
      _reload();
    }

    return SafeArea(
      child: FutureBuilder<List<Activity>>(
        future: _future,
        builder: (context, snapshot) {
          final activities = snapshot.data ?? const <Activity>[];
          final marked = {
            for (final activity in activities)
              DateTime.fromMillisecondsSinceEpoch(activity.startedAtEpochMs).day,
          };
          final dayActivities = activities.where((activity) {
            final day =
                DateTime.fromMillisecondsSinceEpoch(activity.startedAtEpochMs);
            return day.year == _month.year &&
                day.month == _month.month &&
                day.day == _selectedDay;
          }).toList();

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              Text(
                'History',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => setState(() {
                              _month = DateTime(_month.year, _month.month - 1);
                              _selectedDay = 1;
                              _reload();
                            }),
                            icon: const Icon(Icons.chevron_left),
                          ),
                          Expanded(
                            child: Text(
                              '${formatMonthTitle(_month)} ${_month.year}',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          IconButton(
                            onPressed: () => setState(() {
                              _month = DateTime(_month.year, _month.month + 1);
                              _selectedDay = 1;
                              _reload();
                            }),
                            icon: const Icon(Icons.chevron_right),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      MonthGrid(
                        month: _month,
                        selectedDay: _selectedDay,
                        markedDays: marked,
                        onSelectDay: (day) => setState(() => _selectedDay = day),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                '$_selectedDay ${formatMonthTitle(_month)}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              if (dayActivities.isEmpty)
                const Card(
                  child: ListTile(
                    title: Text('No activities'),
                    subtitle: Text('Nothing recorded on this day'),
                  ),
                )
              else
                for (final activity in dayActivities)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ActivityTile(activity: activity, units: units),
                  ),
            ],
          );
        },
      ),
    );
  }
}
