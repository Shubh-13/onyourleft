import 'package:flutter/material.dart';

class MockMap extends StatelessWidget {
  const MockMap({
    super.key,
    required this.progress,
    this.rounded = true,
    this.showChrome = true,
  });

  final double progress;
  final bool rounded;
  final bool showChrome;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return ClipRRect(
      borderRadius: BorderRadius.circular(rounded ? 24 : 0),
      child: Stack(
        children: [
          CustomPaint(
            painter: _DarkMapPainter(
              progress: progress.clamp(0.12, 1),
              accent: accent,
            ),
            child: const SizedBox.expand(),
          ),
          if (showChrome)
            const Positioned(
              left: 14,
              top: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('River path', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                  SizedBox(height: 2),
                  Text('Placeholder route', style: TextStyle(color: Color(0xFFB0B0B8), fontSize: 12)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _DarkMapPainter extends CustomPainter {
  _DarkMapPainter({required this.progress, required this.accent});

  final double progress;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF121418));

    final block = Paint()..color = const Color(0xFF1B1E24);
    for (var x = 0; x < 5; x++) {
      for (var y = 0; y < 7; y++) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(18.0 + x * 78, 24.0 + y * 86, 58, 64),
            const Radius.circular(6),
          ),
          block,
        );
      }
    }

    final road = Paint()
      ..color = const Color(0xFF2A2E36)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(0, size.height * 0.28), Offset(size.width, size.height * 0.34), road);
    canvas.drawLine(Offset(size.width * 0.32, 0), Offset(size.width * 0.38, size.height), road);
    canvas.drawLine(Offset(size.width * 0.68, 0), Offset(size.width * 0.62, size.height), road);

    final path = Path()
      ..moveTo(size.width * 0.22, size.height * 0.72)
      ..lineTo(size.width * 0.22, size.height * 0.30)
      ..lineTo(size.width * 0.74, size.height * 0.30)
      ..lineTo(size.width * 0.74, size.height * 0.62)
      ..lineTo(size.width * 0.40, size.height * 0.62);

    final metric = path.computeMetrics().first;
    final drawn = metric.extractPath(0, metric.length * progress);
    canvas.drawPath(
      drawn,
      Paint()
        ..color = accent
        ..strokeWidth = 5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final start = metric.getTangentForOffset(0)?.position;
    final end = metric.getTangentForOffset(metric.length * progress)?.position;
    if (start != null) {
      canvas.drawCircle(start, 6, Paint()..color = accent);
    }
    if (end != null) {
      canvas.drawCircle(end, 7, Paint()..color = accent);
    }
  }

  @override
  bool shouldRepaint(covariant _DarkMapPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.accent != accent;
  }
}
