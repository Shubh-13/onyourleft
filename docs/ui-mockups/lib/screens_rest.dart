import 'package:flutter/material.dart';

import 'mock_map.dart';
import 'placeholder_data.dart';
import 'theme.dart';

class AccentPicker extends StatefulWidget {
  const AccentPicker({super.key, required this.selected, required this.onChanged});

  final Color selected;
  final ValueChanged<Color> onChanged;

  @override
  State<AccentPicker> createState() => _AccentPickerState();
}

class _AccentPickerState extends State<AccentPicker> {
  late final TextEditingController _hexController;
  String? _hexError;

  @override
  void initState() {
    super.initState();
    _hexController = TextEditingController(text: _toHex(widget.selected));
  }

  @override
  void didUpdateWidget(covariant AccentPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _hexController.text = _toHex(widget.selected);
    }
  }

  @override
  void dispose() {
    _hexController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Accent', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final option in accentOptions)
              ChoiceChip(
                label: Text(option.label),
                selected: option.color == widget.selected,
                onSelected: (_) => widget.onChanged(option.color),
                avatar: CircleAvatar(backgroundColor: option.color, radius: 8),
              ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _hexController,
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(
            labelText: 'Custom hex',
            hintText: '#3DDC97',
            errorText: _hexError,
            filled: true,
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12),
              child: CircleAvatar(backgroundColor: widget.selected, radius: 10),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
          onSubmitted: _applyHex,
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => _applyHex(_hexController.text),
            child: const Text('Apply hex'),
          ),
        ),
      ],
    );
  }

  void _applyHex(String raw) {
    final parsed = parseHexColor(raw);
    if (parsed == null) {
      setState(() => _hexError = 'Use a hex like #3DDC97');
      return;
    }
    setState(() => _hexError = null);
    widget.onChanged(parsed);
  }
}

String _toHex(Color color) {
  final value = color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase();
  return '#$value';
}

Color? parseHexColor(String raw) {
  final cleaned = raw.trim().replaceFirst('#', '');
  if (cleaned.length != 6) return null;
  final value = int.tryParse(cleaned, radix: 16);
  if (value == null) return null;
  return Color(0xFF000000 | value);
}

String formatDuration(int seconds) {
  final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
  final rest = (seconds % 60).toString().padLeft(2, '0');
  return '$minutes:$rest';
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.activity});

  final ActivitySummary activity;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(title: Text(activity.title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          SizedBox(height: 260, child: MockMap(progress: 1)),
          const SizedBox(height: 16),
          Text(
            '${activity.distanceKm.toStringAsFixed(2)} km',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          Text(activity.whenLabel, style: const TextStyle(color: Color(0xFF9A9AA3))),
          const SizedBox(height: 14),
          Row(
            children: [
              _DetailStat(label: 'Duration', value: activity.durationLabel),
              const SizedBox(width: 8),
              _DetailStat(label: 'Pace', value: activity.paceLabel),
              const SizedBox(width: 8),
              _DetailStat(
                label: 'Elev',
                value: activity.elevationM == null ? '—' : '${activity.elevationM} m',
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(Icons.favorite_outline, color: accent),
              title: const Text('Heart rate'),
              subtitle: Text(
                activity.hasHeartRate
                    ? 'Average ${activity.avgHeartRate} bpm'
                    : 'No heart-rate data for this activity',
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.push(context, fadeSlideRoute(SplitsScreen(activity: activity))),
            child: const Text('View splits'),
          ),
        ],
      ),
    );
  }
}

class _DetailStat extends StatelessWidget {
  const _DetailStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF16161A),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(label, style: const TextStyle(color: Color(0xFF9A9AA3), fontSize: 12)),
            const SizedBox(height: 4),
            Text(value, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

class SplitsScreen extends StatefulWidget {
  const SplitsScreen({super.key, required this.activity});

  final ActivitySummary activity;

  @override
  State<SplitsScreen> createState() => _SplitsScreenState();
}

class _SplitsScreenState extends State<SplitsScreen> {
  String _kind = 'Distance';
  final _intervalController = TextEditingController(text: '1.0');

  @override
  void dispose() {
    _intervalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Splits')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Distance', label: Text('Distance')),
              ButtonSegment(value: 'Time', label: Text('Time')),
            ],
            selected: {_kind},
            onSelectionChanged: (value) => setState(() => _kind = value.first),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _intervalController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: _kind == 'Distance' ? 'Interval (km)' : 'Interval (minutes)',
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 1; i <= 5; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  title: Text('Split $i'),
                  trailing: Text(
                    _kind == 'Distance' ? '5:${10 + i} /km' : '0.2$i km',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.accent,
    required this.onAccentChanged,
  });

  final Color accent;
  final ValueChanged<Color> onAccentChanged;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Text('Settings', style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          AccentPicker(selected: accent, onChanged: onAccentChanged),
          const SizedBox(height: 18),
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.straighten),
                  title: Text('Units'),
                  subtitle: Text('Metric · km, min/km, metres'),
                ),
                Divider(height: 1),
                SwitchListTile(
                  title: Text('Keep screen on while recording'),
                  value: true,
                  onChanged: null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Privacy', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.phone_android_outlined),
                  title: Text('Stored on this phone only'),
                  subtitle: Text('No account and no cloud sync.'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.cloud_off_outlined),
                  title: Text('Backup is off'),
                  subtitle: Text('Track data stays out of Android backup.'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.lock_outline),
                  title: Text('No export in V1'),
                  subtitle: Text('No share feed or third-party connection.'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
