import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../state/providers.dart';
import '../format/display_format.dart';
import '../theme/accent.dart';
import 'accent_picker.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late final TextEditingController _splitController;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(prefsControllerProvider.notifier);
    final units = prefs.units;
    final text = prefs.splitKind == SplitKind.distance
        ? displayDistanceMeters(prefs.splitDistanceMeters, units).toString()
        : (prefs.splitDurationMs / 60000).toString();
    _splitController = TextEditingController(text: text);
  }

  @override
  void dispose() {
    _splitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(prefsControllerProvider);
    final prefs = ref.read(prefsControllerProvider.notifier);
    final accent = ref.watch(accentColorProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          AccentPicker(
            selected: accent,
            onChanged: (color) => prefs.setAccentHex(colorToHex(color)),
          ),
          const SizedBox(height: 18),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.straighten),
                  title: const Text('Units'),
                  subtitle: Text(
                    prefs.units == UnitSystem.metric
                        ? 'Metric · km, min/km, metres'
                        : 'Imperial · mi, min/mi, feet',
                  ),
                  trailing: SegmentedButton<UnitSystem>(
                    segments: const [
                      ButtonSegment(value: UnitSystem.metric, label: Text('km')),
                      ButtonSegment(value: UnitSystem.imperial, label: Text('mi')),
                    ],
                    selected: {prefs.units},
                    onSelectionChanged: (value) => prefs.setUnits(value.first),
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Keep screen on while recording'),
                  value: prefs.keepScreenOn,
                  onChanged: prefs.setKeepScreenOn,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Default splits', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SegmentedButton<SplitKind>(
                    segments: const [
                      ButtonSegment(
                        value: SplitKind.distance,
                        label: Text('Distance'),
                      ),
                      ButtonSegment(value: SplitKind.time, label: Text('Time')),
                    ],
                    selected: {prefs.splitKind},
                    onSelectionChanged: (value) async {
                      await prefs.setSplitKind(value.first);
                      _splitController.text = value.first == SplitKind.distance
                          ? displayDistanceMeters(
                              prefs.splitDistanceMeters,
                              prefs.units,
                            ).toString()
                          : (prefs.splitDurationMs / 60000).toString();
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _splitController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: prefs.splitKind == SplitKind.distance
                          ? 'Default interval (${distanceUnitLabel(prefs.units)})'
                          : 'Default interval (minutes)',
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onSubmitted: _saveSplitDefault,
                  ),
                ],
              ),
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
                  subtitle: Text('Activities stay on this device.'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveSplitDefault(String raw) async {
    final value = double.tryParse(raw.trim());
    if (value == null || value <= 0) {
      return;
    }
    final prefs = ref.read(prefsControllerProvider.notifier);
    if (prefs.splitKind == SplitKind.distance) {
      final meters = prefs.units == UnitSystem.metric
          ? kilometersToMeters(value)
          : milesToMeters(value);
      await prefs.setSplitDistanceMeters(meters);
    } else {
      await prefs.setSplitDurationMs((value * 60000).round());
    }
  }
}
