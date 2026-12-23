import 'dart:async';

import 'package:data/data.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/accent.dart';
import 'fallback_track_map.dart';
import 'map_support.dart';
import 'track_geometry.dart';

class TrackMap extends StatefulWidget {
  const TrackMap({
    super.key,
    required this.points,
    this.follow = false,
    this.rounded = true,
  });

  final List<MapTrackPoint> points;
  final bool follow;
  final bool rounded;

  @override
  State<TrackMap> createState() => _TrackMapState();
}

class _TrackMapState extends State<TrackMap> {
  MapLibreMapController? _controller;
  final List<Line> _lines = [];
  bool _styleReady = false;
  bool _useFallback = !nativeMapSupported;
  Timer? _styleTimeout;

  @override
  void initState() {
    super.initState();
    if (!_useFallback) {
      _styleTimeout = Timer(const Duration(seconds: 8), () {
        if (mounted && !_styleReady) {
          setState(() => _useFallback = true);
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant TrackMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_styleReady && !_useFallback) {
      unawaited(_syncTrack());
    }
  }

  @override
  void dispose() {
    _styleTimeout?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_useFallback) {
      return FallbackTrackMap(points: widget.points, rounded: widget.rounded);
    }

    final dark = Theme.of(context).brightness == Brightness.dark;
    final initial = widget.points.isEmpty
        ? const LatLng(20, 0)
        : LatLng(widget.points.last.latitude, widget.points.last.longitude);

    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.rounded ? 24 : 0),
      child: Stack(
        children: [
          MapLibreMap(
            styleString: dark ? openFreeMapDarkStyle : openFreeMapLightStyle,
            initialCameraPosition: CameraPosition(
              target: initial,
              zoom: widget.points.isEmpty ? 2 : 15,
            ),
            myLocationEnabled: false,
            compassEnabled: false,
            attributionEnabled: true,
            onMapCreated: (controller) => _controller = controller,
            onStyleLoadedCallback: () async {
              _styleReady = true;
              _styleTimeout?.cancel();
              await _syncTrack();
            },
          ),
          const Positioned(
            left: 10,
            bottom: 8,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0x990B0B0D),
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  osmAttribution,
                  style: TextStyle(fontSize: 10, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _syncTrack() async {
    final controller = _controller;
    if (controller == null || !_styleReady) {
      return;
    }
    try {
      for (final line in List<Line>.from(_lines)) {
        await controller.removeLine(line);
      }
      _lines.clear();
      if (!mounted) {
        return;
      }
      final color = mapLineColor(Theme.of(context).colorScheme.primary);
      for (final segment in splitTrackBySegment(widget.points)) {
        if (segment.length < 2) {
          continue;
        }
        final line = await controller.addLine(
          LineOptions(
            geometry: [
              for (final point in segment) LatLng(point.latitude, point.longitude),
            ],
            lineColor: color,
            lineWidth: 4.5,
            lineJoin: 'round',
          ),
        );
        _lines.add(line);
      }
      await _moveCamera(controller);
    } catch (_) {
      if (mounted) {
        setState(() => _useFallback = true);
      }
    }
  }

  Future<void> _moveCamera(MapLibreMapController controller) async {
    if (widget.points.isEmpty) {
      return;
    }
    if (widget.follow) {
      final last = widget.points.last;
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(LatLng(last.latitude, last.longitude), 16),
      );
      return;
    }
    if (widget.points.length == 1) {
      final point = widget.points.first;
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(LatLng(point.latitude, point.longitude), 15),
      );
      return;
    }
    var minLat = widget.points.first.latitude;
    var maxLat = minLat;
    var minLon = widget.points.first.longitude;
    var maxLon = minLon;
    for (final point in widget.points) {
      minLat = point.latitude < minLat ? point.latitude : minLat;
      maxLat = point.latitude > maxLat ? point.latitude : maxLat;
      minLon = point.longitude < minLon ? point.longitude : minLon;
      maxLon = point.longitude > maxLon ? point.longitude : maxLon;
    }
    await controller.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(
          southwest: LatLng(minLat, minLon),
          northeast: LatLng(maxLat, maxLon),
        ),
        left: 36,
        top: 36,
        right: 36,
        bottom: 36,
      ),
    );
  }
}
