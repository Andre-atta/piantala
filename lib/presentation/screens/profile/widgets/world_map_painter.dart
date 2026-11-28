import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';
import 'package:piantala/presentation/screens/profile/widgets/paper_depth.dart';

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

  /// Continenti a spigoli (coordinate della mappa 326 x 180).
  static const List<List<Offset>> _landmasses = [
    // Nord America
    [
      Offset(31, 36), Offset(44, 30), Offset(62, 31), Offset(76, 26),
      Offset(96, 32), Offset(108, 40), Offset(100, 48), Offset(104, 56),
      Offset(92, 62), Offset(86, 71), Offset(78, 63), Offset(70, 67),
      Offset(62, 58), Offset(52, 61), Offset(46, 52), Offset(36, 48),
    ],
    // Groenlandia
    [
      Offset(107, 24), Offset(120, 19), Offset(134, 23), Offset(131, 32),
      Offset(124, 41), Offset(116, 38), Offset(110, 32),
    ],
    // Sud America
    [
      Offset(84, 84), Offset(96, 82), Offset(108, 90), Offset(112, 100),
      Offset(104, 112), Offset(102, 124), Offset(98, 136), Offset(94, 148),
      Offset(90, 138), Offset(88, 122), Offset(82, 108), Offset(80, 94),
    ],
    // Europa
    [
      Offset(156, 46), Offset(166, 40), Offset(178, 39), Offset(190, 44),
      Offset(193, 52), Offset(184, 58), Offset(187, 66), Offset(176, 67),
      Offset(172, 60), Offset(164, 65), Offset(158, 58),
    ],
    // Africa
    [
      Offset(170, 82), Offset(184, 77), Offset(198, 80), Offset(210, 88),
      Offset(215, 98), Offset(208, 106), Offset(210, 116), Offset(202, 128),
      Offset(196, 137), Offset(188, 134), Offset(184, 122), Offset(178, 108),
      Offset(170, 96),
    ],
    // Isola
    [
      Offset(141, 136), Offset(150, 132), Offset(160, 135), Offset(166, 142),
      Offset(158, 149), Offset(147, 148),
    ],
    // Asia
    [
      Offset(218, 40), Offset(234, 31), Offset(256, 27), Offset(280, 29),
      Offset(298, 36), Offset(305, 46), Offset(294, 53), Offset(284, 59),
      Offset(270, 56), Offset(262, 63), Offset(252, 56), Offset(240, 61),
      Offset(228, 54), Offset(220, 48),
    ],
    // Australia
    [
      Offset(265, 126), Offset(278, 119), Offset(292, 122), Offset(306, 128),
      Offset(311, 138), Offset(300, 147), Offset(284, 148), Offset(272, 142),
    ],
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
      ..strokeJoin = StrokeJoin.miter;
    final outline = Paint()
      ..color = outlineColor
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.miter;
    for (final land in _landmasses) {
      final path = _polygon(land);
      canvas
        ..drawPath(path, halo)
        ..drawPath(path, fill)
        ..drawPath(path, outline);
    }
  }

  Path _polygon(List<Offset> points) {
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      path.lineTo(point.dx, point.dy);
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
