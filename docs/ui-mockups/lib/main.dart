import 'dart:async';

import 'package:flutter/material.dart';

import 'mock_map.dart';
import 'placeholder_data.dart';
import 'screens_rest.dart';
import 'theme.dart';

void main() {
  runApp(const MockupApp());
}

class MockupApp extends StatefulWidget {
  const MockupApp({super.key});

  @override
  State<MockupApp> createState() => _MockupAppState();
}

class _MockupAppState extends State<MockupApp> {
  Color _accent = accentOptions.firstWhere((option) => option.id == 'mint').color;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Activity mockups',
      debugShowCheckedModeBanner: false,
      theme: buildDarkAccentTheme(_accent),
      builder: (context, child) {
        return ColoredBox(
          color: const Color(0xFF0B0B0D),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        );
      },
      home: ShellScreen(
        accent: _accent,
        onAccentChanged: (option) => setState(() => _accent = option),
      ),
    );
  }
}

class ShellScreen extends StatefulWidget {
  const ShellScreen({
    super.key,
    required this.accent,
    required this.onAccentChanged,
  });

  final Color accent;
  final ValueChanged<Color> onAccentChanged;

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(accent: widget.accent, onAccentChanged: widget.onAccentChanged),
      const HistoryScreen(),
      SettingsScreen(accent: widget.accent, onAccentChanged: widget.onAccentChanged),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), selectedIcon: Icon(Icons.calendar_month), label: 'History'),
          NavigationDestination(icon: Icon(Icons.tune_outlined), selectedIcon: Icon(Icons.tune), label: 'Settings'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.accent,
    required this.onAccentChanged,
  });

  final Color accent;
  final ValueChanged<Color> onAccentChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tonight’s session', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                    Text('Ready to record?', style: Theme.of(context).textTheme.headlineSmall),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_rounded),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AccentPicker(selected: accent, onChanged: onAccentChanged),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => Navigator.push(context, fadeSlideRoute(const RecordingScreen(activityType: 'Run'))),
                  icon: const Icon(Icons.directions_run_rounded),
                  label: const Text('Start run'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.push(context, fadeSlideRoute(const RecordingScreen(activityType: 'Walk'))),
                  icon: const Icon(Icons.directions_walk_rounded),
                  label: const Text('Start walk'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Text('Overview', style: Theme.of(context).textTheme.titleMedium),
              const Spacer(),
              Text('This week', style: TextStyle(color: scheme.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _AccentStatCard(
                  icon: Icons.route_rounded,
                  label: 'Distance',
                  value: '15.3',
                  unit: 'km',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _DarkStatCard(
                  icon: Icons.timer_outlined,
                  label: 'Duration',
                  value: '1h 36m',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: const [
              Expanded(child: _DarkStatCard(icon: Icons.local_fire_department_outlined, label: 'Calories', value: '842')),
              SizedBox(width: 10),
              Expanded(child: _DarkStatCard(icon: Icons.directions_walk_rounded, label: 'Steps', value: '18,420')),
              SizedBox(width: 10),
              Expanded(child: _DarkStatCard(icon: Icons.flag_outlined, label: 'Sessions', value: '4')),
            ],
          ),
          const SizedBox(height: 22),
          Text('Recent activity', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          ...placeholderActivities.take(3).map(
                (activity) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ActivityTile(activity: activity),
                ),
              ),
        ],
      ),
    );
  }
}

class _AccentStatCard extends StatelessWidget {
  const _AccentStatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
  });

  final IconData icon;
  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      height: 118,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(22)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF0B0B0D)),
          const Spacer(),
          Text(label, style: const TextStyle(color: Color(0xFF0B0B0D), fontWeight: FontWeight.w600)),
          Text.rich(
            TextSpan(
              text: value,
              style: const TextStyle(color: Color(0xFF0B0B0D), fontSize: 26, fontWeight: FontWeight.w800),
              children: [TextSpan(text: ' $unit', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))],
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkStatCard extends StatelessWidget {
  const _DarkStatCard({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 118,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF16161A),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
          const Spacer(),
          Text(label, style: const TextStyle(color: Color(0xFF9A9AA3), fontSize: 12)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
        ],
      ),
    );
  }
}

class ActivityTile extends StatelessWidget {
  const ActivityTile({super.key, required this.activity});

  final ActivitySummary activity;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: () => Navigator.push(context, fadeSlideRoute(DetailScreen(activity: activity))),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF222228),
          child: Icon(
            activity.type == 'Run' ? Icons.directions_run_rounded : Icons.directions_walk_rounded,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(activity.title),
        subtitle: Text(activity.whenLabel),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('${activity.distanceKm.toStringAsFixed(2)} km', style: const TextStyle(fontWeight: FontWeight.w700)),
            Text(activity.durationLabel, style: const TextStyle(color: Color(0xFF9A9AA3), fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class RecordingScreen extends StatefulWidget {
  const RecordingScreen({super.key, required this.activityType});

  final String activityType;

  @override
  State<RecordingScreen> createState() => _RecordingScreenState();
}

class _RecordingScreenState extends State<RecordingScreen> {
  Timer? _timer;
  int _seconds = 0;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_paused) setState(() => _seconds += 1);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final distance = _seconds * (widget.activityType == 'Run' ? 0.0031 : 0.0014);
    final accent = Theme.of(context).colorScheme.primary;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: MockMap(
              progress: (_seconds / 80).clamp(0.12, 1),
              rounded: false,
              showChrome: false,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Align(
                alignment: Alignment.topLeft,
                child: IconButton.filledTonal(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              decoration: const BoxDecoration(
                color: Color(0xF216161A),
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formatDuration(_seconds),
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _paused ? '${widget.activityType} paused' : '${widget.activityType} in progress',
                    style: const TextStyle(color: Color(0xFF9A9AA3)),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _MapStat(label: 'Distance', value: distance.toStringAsFixed(2), unit: 'km'),
                      _MapStat(
                        label: 'Pace',
                        value: widget.activityType == 'Run' ? '5:22' : '12:40',
                        unit: '/km',
                      ),
                      const _MapStat(label: 'GPS', value: 'Locked', unit: ''),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton.filledTonal(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                      const SizedBox(width: 18),
                      SizedBox(
                        width: 68,
                        height: 68,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: accent,
                            foregroundColor: const Color(0xFF0B0B0D),
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          onPressed: () => setState(() => _paused = !_paused),
                          child: Icon(_paused ? Icons.play_arrow_rounded : Icons.pause_rounded, size: 34),
                        ),
                      ),
                      const SizedBox(width: 18),
                      IconButton.filledTonal(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            fadeSlideRoute(DetailScreen(activity: placeholderActivities.first)),
                          );
                        },
                        icon: const Icon(Icons.stop_rounded),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapStat extends StatelessWidget {
  const _MapStat({required this.label, required this.value, required this.unit});

  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF9A9AA3), fontSize: 12)),
          const SizedBox(height: 4),
          Text.rich(
            TextSpan(
              text: value,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
              children: [
                if (unit.isNotEmpty)
                  TextSpan(
                    text: ' $unit',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF9A9AA3)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  int _selectedDay = 23;
  String _range = 'Monthly';

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final marked = placeholderActivities.map((activity) => activity.day).toSet();
    final dayActivities = placeholderActivities.where((activity) => activity.day == _selectedDay).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Text('History', style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: const Color(0xFF16161A), borderRadius: BorderRadius.circular(24)),
            child: Row(
              children: [
                for (final range in ['Daily', 'Weekly', 'Monthly'])
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _range = range),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: _range == range ? accent : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          range,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: _range == range ? const Color(0xFF0B0B0D) : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text('December', style: Theme.of(context).textTheme.titleMedium),
                      const Spacer(),
                      const Text('2026', style: TextStyle(color: Color(0xFF9A9AA3))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 7,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      for (var day = 1; day <= 31; day++)
                        GestureDetector(
                          onTap: () => setState(() => _selectedDay = day),
                          child: Center(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              width: 36,
                              height: 36,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: day == _selectedDay ? accent : Colors.transparent,
                                shape: BoxShape.circle,
                                border: marked.contains(day) && day != _selectedDay
                                    ? Border.all(color: accent.withValues(alpha: 0.7))
                                    : null,
                              ),
                              child: Text(
                                '$day',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: day == _selectedDay ? const Color(0xFF0B0B0D) : Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text('$_selectedDay December', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          if (dayActivities.isEmpty)
            const Card(
              child: ListTile(
                title: Text('No activities'),
                subtitle: Text('Nothing recorded on this day'),
              ),
            )
          else
            ...dayActivities.map(
              (activity) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ActivityTile(activity: activity),
              ),
            ),
        ],
      ),
    );
  }
}
