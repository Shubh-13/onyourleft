import 'dart:async';
import 'dart:typed_data';

import 'package:data/data.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/accent.dart';
import 'fallback_track_map.dart';
import 'map_support.dart';
import 'track_geometry.dart';

class TrackMapHandle {
  MapLibreMapController? controller;
  bool styleReady = false;
  bool trackReady = false;

  Future<Uint8List?> takeSnapshot() async {
    final deadline = DateTime.now().add(const Duration(seconds: 12));
    while ((!styleReady || !trackReady) && DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    final map = controller;
    if (map == null || !styleReady) {
      return null;
    }
    // Style load is not the same as tiles and the route line being painted.
    await Future<void>.delayed(const Duration(seconds: 4));
    try {
      return await map.takeSnapshot();
    } catch (_) {
      return null;
    }
  }
}

class TrackMap extends StatefulWidget {
  const TrackMap({
    super.key,
    required this.points,
    this.follow = false,
    this.rounded = true,
    this.handle,
  });

  final List<MapTrackPoint> points;
  final bool follow;
  final bool rounded;
  final TrackMapHandle? handle;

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
      _styleTimeout = Timer(const Duration(seconds: 20), () {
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
            onMapCreated: (controller) {
              _controller = controller;
              widget.handle?.controller = controller;
            },
            onStyleLoadedCallback: () async {
              _styleReady = true;
              widget.handle?.styleReady = true;
              widget.handle?.trackReady = false;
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
              for (final point in segment)
                LatLng(point.latitude, point.longitude),
            ],
            lineColor: color,
            lineWidth: 4.5,
            lineJoin: 'round',
          ),
        );
        _lines.add(line);
      }
      await _moveCamera(controller);
      widget.handle?.trackReady = true;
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
    // Stationary tracks collapse to a point. Zero-size bounds leave the map blank.
    final collapsed =
        (maxLat - minLat).abs() < 0.0002 && (maxLon - minLon).abs() < 0.0002;
    if (widget.points.length == 1 || collapsed) {
      final point = widget.points.last;
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(LatLng(point.latitude, point.longitude), 15),
      );
      return;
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
