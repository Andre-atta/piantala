import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';
import 'package:piantala/presentation/screens/profile/widgets/paper_depth.dart';

class _Landmass {
  const _Landmass(this.center, this.width, this.height, this.seed);

  final Offset center;
  final double width;
  final double height;
  final int seed;
}

/// Mappa invecchiata: carta con alone, pieghe, righello, sentieri, isole,
/// rosa dei venti, percorso puntinato e due spille agli angoli.
class WorldMapPainter extends CustomPainter {
  const WorldMapPainter({
    required this.inkColor,
    required this.outlineColor,
    required this.accentColor,
    required this.leftPinColor,
    required this.rightPinColor,
    required this.highlightColor,
  });

  final Color inkColor;
  final Color outlineColor;
  final Color accentColor;
  final Color leftPinColor;
  final Color rightPinColor;
  final Color highlightColor;

  static const _landmasses = [
    _Landmass(Offset(71, 49), 80, 40, 1),
    _Landmass(Offset(120, 30), 27, 15, 2),
    _Landmass(Offset(95, 115), 32, 64, 3),
    _Landmass(Offset(174, 53), 36, 26, 4),
    _Landmass(Offset(190, 104), 46, 64, 5),
    _Landmass(Offset(153, 141), 24, 16, 6),
    _Landmass(Offset(252, 46), 68, 26, 7),
    _Landmass(Offset(288, 133), 48, 26, 8),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paper = irregularRectPath(rect, seed: 5, jitter: 1.2);
    paintPaperDepth(canvas, paper);

    canvas
      ..save()
      ..clipPath(paper)
      ..drawPath(paper, Paint()..color = ProfilePalette.mapPaper)
      ..drawRect(
        rect,
        Paint()
          ..shader = RadialGradient(
            radius: 0.8,
            colors: [
              ProfilePalette.clear,
              ProfilePalette.mapEdge.withValues(alpha: 0.55),
            ],
            stops: const [0.55, 1],
          ).createShader(rect),
      );

    _paintFolds(canvas, size);
    _paintRuler(canvas, size);
    _paintTrails(canvas);
    _paintLand(canvas);
    _paintRoute(canvas);
    _paintCompass(canvas, size);
    canvas
      ..restore()
      ..drawPath(
        paper,
        Paint()
          ..color = ProfilePalette.mapInk
          ..strokeWidth = ProfileMetrics.paperOutlineWidth
          ..style = PaintingStyle.stroke,
      );

    paintTactilePin(
      canvas: canvas,
      center: const Offset(16, 8),
      radius: ProfileMetrics.pinRadius,
      fill: leftPinColor,
      inkColor: inkColor,
      highlightColor: highlightColor,
    );
    paintTactilePin(
      canvas: canvas,
      center: Offset(size.width - 16, 6),
      radius: ProfileMetrics.pinRadius,
      fill: rightPinColor,
      inkColor: inkColor,
      highlightColor: highlightColor,
    );
  }

  void _paintFolds(Canvas canvas, Size size) {
    final dark = Paint()
      ..color = ProfilePalette.mapInk.withValues(alpha: 0.28)
      ..strokeWidth = 0.9;
    final light = Paint()
      ..color = ProfilePalette.tapeShine
      ..strokeWidth = 1;
    for (final x in [108.0, 216.0]) {
      canvas
        ..drawLine(Offset(x, 0), Offset(x, size.height), dark)
        ..drawLine(Offset(x + 1, 0), Offset(x + 1, size.height), light);
    }
  }

  void _paintRuler(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ProfilePalette.mapInk.withValues(alpha: 0.7)
      ..strokeWidth = 0.8;
    var index = 0;
    for (var x = ProfileMetrics.mapRulerStep;
        x < size.width - ProfileMetrics.mapRulerStep;
        x += ProfileMetrics.mapRulerStep) {
      final length = index % 5 == 4 ? 6.0 : 3.5;
      canvas
        ..drawLine(Offset(x, 2), Offset(x, 2 + length), paint)
        ..drawLine(
          Offset(x, size.height - 2),
          Offset(x, size.height - 2 - length),
          paint,
        );
      index++;
    }
  }

  void _paintTrails(Canvas canvas) {
    final paint = Paint()
      ..color = ProfilePalette.mapPath
      ..strokeWidth = 0.9
      ..style = PaintingStyle.stroke;
    final horizontalA = Path()
      ..moveTo(0, 64)
      ..quadraticBezierTo(80, 56, 170, 66)
      ..quadraticBezierTo(250, 74, 326, 60);
    final horizontalB = Path()
      ..moveTo(0, 124)
      ..quadraticBezierTo(100, 130, 200, 120)
      ..quadraticBezierTo(270, 114, 326, 124);
    drawDashedPath(canvas, horizontalA, paint, dash: 6, gap: 4);
    drawDashedPath(canvas, horizontalB, paint, dash: 6, gap: 4);
    for (final x in [87.0, 173.0, 247.0]) {
      drawDashedPath(
        canvas,
        Path()
          ..moveTo(x, 8)
          ..lineTo(x + 2, 172),
        paint..color = ProfilePalette.mapPath.withValues(alpha: 0.55),
        dash: 4,
        gap: 4,
      );
    }
  }

  void _paintLand(Canvas canvas) {
    final fill = Paint()..color = ProfilePalette.landFill;
    final halo = Paint()
      ..color = ProfilePalette.landHalo.withValues(alpha: 0.5)
      ..strokeWidth = 4.5
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;
    final outline = Paint()
      ..color = outlineColor
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;
    for (final land in _landmasses) {
      final path = _blobPath(land);
      canvas
        ..drawPath(path, halo)
        ..drawPath(path, fill)
        ..drawPath(path, outline);
    }
  }

  Path _blobPath(_Landmass land) {
    final random = math.Random(land.seed);
    const count = 8;
    final points = <Offset>[
      for (var i = 0; i < count; i++)
        Offset(
          land.center.dx +
              math.cos(2 * math.pi * i / count) *
                  land.width /
                  2 *
                  (0.82 + random.nextDouble() * 0.3),
          land.center.dy +
              math.sin(2 * math.pi * i / count) *
                  land.height /
                  2 *
                  (0.82 + random.nextDouble() * 0.3),
        ),
    ];
    Offset mid(Offset a, Offset b) => Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
    final start = mid(points[count - 1], points[0]);
    final path = Path()..moveTo(start.dx, start.dy);
    for (var i = 0; i < count; i++) {
      final end = mid(points[i], points[(i + 1) % count]);
      path.quadraticBezierTo(points[i].dx, points[i].dy, end.dx, end.dy);
    }
    return path..close();
  }

  void _paintRoute(Canvas canvas) {
    final route = Path()
      ..moveTo(181, 82)
      ..cubicTo(200, 90, 232, 94, 251, 82)
      ..quadraticBezierTo(272, 76, 286, 118);
    drawDashedPath(
      canvas,
      route,
      Paint()
        ..color = accentColor
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
      dash: 1.5,
      gap: 4,
    );
  }

  void _paintCompass(Canvas canvas, Size size) {
    const center = Offset(284, 52);
    const r = 12.0;
    final ring = Paint()
      ..color = ProfilePalette.mapInk.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    final star = Path()
      ..moveTo(center.dx, center.dy - r)
      ..lineTo(center.dx + r * 0.28, center.dy - r * 0.28)
      ..lineTo(center.dx + r, center.dy)
      ..lineTo(center.dx + r * 0.28, center.dy + r * 0.28)
      ..lineTo(center.dx, center.dy + r)
      ..lineTo(center.dx - r * 0.28, center.dy + r * 0.28)
      ..lineTo(center.dx - r, center.dy)
      ..lineTo(center.dx - r * 0.28, center.dy - r * 0.28)
      ..close();
    canvas
      ..drawCircle(center, r + 5, ring)
      ..drawCircle(center, r + 8, ring)
      ..drawPath(star, Paint()..color = accentColor)
      ..drawPath(
        star,
        Paint()
          ..color = inkColor
          ..strokeWidth = 0.9
          ..style = PaintingStyle.stroke,
      );

    final label = TextPainter(
      text: TextSpan(
        text: 'N',
        style: TextStyle(
          color: outlineColor,
          fontSize: 9,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    label.paint(
      canvas,
      Offset(center.dx - label.width / 2, center.dy - r - 22),
    );
  }

  @override
  bool shouldRepaint(WorldMapPainter oldDelegate) =>
      inkColor != oldDelegate.inkColor ||
      outlineColor != oldDelegate.outlineColor ||
      accentColor != oldDelegate.accentColor ||
      leftPinColor != oldDelegate.leftPinColor ||
      rightPinColor != oldDelegate.rightPinColor ||
      highlightColor != oldDelegate.highlightColor;
}
