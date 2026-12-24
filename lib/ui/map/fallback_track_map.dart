import 'package:data/data.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/accent.dart';
import 'map_support.dart';
import 'track_geometry.dart';

class FallbackTrackMap extends StatelessWidget {
  const FallbackTrackMap({
    super.key,
    required this.points,
    this.rounded = true,
  });

  final List<MapTrackPoint> points;
  final bool rounded;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return ClipRRect(
      borderRadius: BorderRadius.circular(rounded ? 24 : 0),
      child: Stack(
        children: [
          CustomPaint(
            painter: _FallbackTrackPainter(
              segments: splitTrackBySegment(points),
              accent: accent,
              background: Theme.of(context).brightness == Brightness.dark
                  ? const Color(0xFF121418)
                  : const Color(0xFFE6E8EC),
            ),
            child: const SizedBox.expand(),
          ),
          const Positioned(
            left: 10,
            bottom: 8,
            child: Text(
              osmAttribution,
              style: TextStyle(fontSize: 10, color: Color(0xFF9A9AA3)),
            ),
          ),
        ],
      ),
    );
  }
}

class _FallbackTrackPainter extends CustomPainter {
  _FallbackTrackPainter({
    required this.segments,
    required this.accent,
    required this.background,
  });

  final List<List<MapTrackPoint>> segments;
  final Color accent;
  final Color background;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = background);
    final all = [for (final segment in segments) ...segment];
    if (all.isEmpty) {
      return;
    }

    var minLat = all.first.latitude;
    var maxLat = all.first.latitude;
    var minLon = all.first.longitude;
    var maxLon = all.first.longitude;
    for (final point in all) {
      minLat = mathMin(minLat, point.latitude);
      maxLat = mathMax(maxLat, point.latitude);
      minLon = mathMin(minLon, point.longitude);
      maxLon = mathMax(maxLon, point.longitude);
    }
    final latSpan = (maxLat - minLat).abs() < 1e-6 ? 1e-6 : maxLat - minLat;
    final lonSpan = (maxLon - minLon).abs() < 1e-6 ? 1e-6 : maxLon - minLon;
    const pad = 28.0;

    Offset project(MapTrackPoint point) {
      final x = pad + (point.longitude - minLon) / lonSpan * (size.width - pad * 2);
      final y =
          pad + (1 - (point.latitude - minLat) / latSpan) * (size.height - pad * 2);
      return Offset(x, y);
    }

    final paint = Paint()
      ..color = accent
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    for (final segment in segments) {
      if (segment.length == 1 || trackIsStationary(segment)) {
        canvas.drawCircle(project(segment.last), 5, Paint()..color = accent);
        continue;
      }
      final path = Path()..moveTo(project(segment.first).dx, project(segment.first).dy);
      for (final point in segment.skip(1)) {
        final offset = project(point);
        path.lineTo(offset.dx, offset.dy);
      }
      canvas.drawPath(path, paint);
    }

    canvas.drawCircle(project(all.first), 5, Paint()..color = accent);
    canvas.drawCircle(project(all.last), 6, Paint()..color = darkBackground);
    canvas.drawCircle(
      project(all.last),
      6,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant _FallbackTrackPainter oldDelegate) {
    return oldDelegate.segments != segments || oldDelegate.accent != accent;
  }
}

double mathMin(double a, double b) => a < b ? a : b;
double mathMax(double a, double b) => a > b ? a : b;
