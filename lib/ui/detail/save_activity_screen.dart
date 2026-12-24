import 'dart:async';

import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../routing/navigation.dart';
import '../../state/providers.dart';
import '../../storage/map_snapshot_store.dart';
import '../format/display_format.dart';
import '../map/track_map.dart';

class SaveActivityScreen extends ConsumerStatefulWidget {
  const SaveActivityScreen({super.key, required this.activityId});

  final String activityId;

  @override
  ConsumerState<SaveActivityScreen> createState() => _SaveActivityScreenState();
}

class _SaveActivityScreenState extends ConsumerState<SaveActivityScreen> {
  final _title = TextEditingController();
  final _notes = TextEditingController();
  final _mapHandle = TrackMapHandle();
  Activity? _activity;
  List<MapTrackPoint> _track = const [];
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final activity = await ref
        .read(activityRepositoryProvider)
        .getById(widget.activityId);
    if (activity == null) {
      setState(() => _error = 'Activity not found');
      return;
    }
    final track = await ref
        .read(sampleRepositoryProvider)
        .mapTrack(widget.activityId);
    if (!mounted) {
      return;
    }
    _title.text = activity.title?.trim().isNotEmpty == true
        ? activity.title!
        : defaultActivityTitle(activity.type, activity.startedAtEpochMs);
    _notes.text = activity.notes ?? '';
    setState(() {
      _activity = activity;
      _track = track;
    });
  }

  Future<void> _save() async {
    final activity = _activity;
    if (activity == null || _saving) {
      return;
    }
    setState(() => _saving = true);
    try {
      String? snapshotPath = activity.mapSnapshotPath;
      final bytes = await _mapHandle.takeSnapshot();
      if (bytes != null && bytes.length > 40000) {
        snapshotPath =
            await MapSnapshotStore().save(activity.id, bytes) ?? snapshotPath;
      }
      final title = _title.text.trim();
      final notes = _notes.text.trim();
      await ref
          .read(activityRepositoryProvider)
          .updateMetadata(
            id: activity.id,
            title: title.isEmpty ? null : title,
            notes: notes.isEmpty ? null : notes,
            mapSnapshotPath: snapshotPath,
          );
      ref.read(historyEpochProvider.notifier).bump();
      if (mounted) {
        context.pushReplacement('/activity/${activity.id}');
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = '$error';
        });
      }
    }
  }

  Widget _withBack({required Widget child}) {
    return PopScope(
      canPop: canLeave(context),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          popOrGo(context);
        }
      },
      child: child,
    );
  }

  PreferredSizeWidget _saveAppBar() {
    return AppBar(
      leading: IconButton(
        tooltip: 'Back',
        onPressed: () => popOrGo(context),
        icon: const Icon(Icons.arrow_back),
      ),
      title: const Text('Save activity'),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null && _activity == null) {
      return _withBack(
        child: Scaffold(
          appBar: _saveAppBar(),
          body: Center(child: Text(_error!)),
        ),
      );
    }
    if (_activity == null) {
      return _withBack(
        child: Scaffold(
          appBar: _saveAppBar(),
          body: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return _withBack(
      child: Scaffold(
        appBar: _saveAppBar(),
        body: Column(
          children: [
            SizedBox(
              height: 240,
              width: double.infinity,
              child: TrackMap(points: _track, handle: _mapHandle),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                children: [
                  TextField(
                    controller: _title,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _notes,
                    minLines: 3,
                    maxLines: 6,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: Text(_saving ? 'Saving…' : 'Save'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
