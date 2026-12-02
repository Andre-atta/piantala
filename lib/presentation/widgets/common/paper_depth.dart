import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';

/// Disegna sotto `path` le tre ombre sfalsate dei fogli di carta.
void paintPaperDepth(
  Canvas canvas,
  Path path, {
  List<PaperShadowLayer> layers = PaperComponentMetrics.paperShadowLayers,
}) {
  for (final layer in layers) {
    final paint = Paint()
      ..color = PaperComponentMetrics.paperShadowInk.withValues(
        alpha: layer.opacity,
      );
    if (layer.blur > 0) {
      paint.maskFilter = MaskFilter.blur(BlurStyle.normal, layer.blur);
    }
    canvas.drawPath(path.shift(Offset(layer.dx, layer.dy)), paint);
  }
}

/// Rettangolo dal bordo leggermente irregolare, deterministico per `seed`.
Path irregularRectPath(
  Rect rect, {
  required int seed,
  double jitter = PaperComponentMetrics.paperEdgeJitter,
}) {
  final random = math.Random(seed);
  double offsetValue() => (random.nextDouble() * 2 - 1) * jitter;

  final points = <Offset>[];
  void addEdge(Offset from, Offset to) {
    final length = (to - from).distance;
    final steps = math.max(
      1,
      (length / PaperComponentMetrics.paperEdgeStep).round(),
    );
    for (var i = 0; i < steps; i++) {
      final t = i / steps;
      final base = Offset.lerp(from, to, t)!;
      points.add(base.translate(offsetValue(), offsetValue()));
    }
  }

  addEdge(rect.topLeft, rect.topRight);
  addEdge(rect.topRight, rect.bottomRight);
  addEdge(rect.bottomRight, rect.bottomLeft);
  addEdge(rect.bottomLeft, rect.topLeft);

  final path = Path()..moveTo(points.first.dx, points.first.dy);
  for (final point in points.skip(1)) {
    path.lineTo(point.dx, point.dy);
  }
  return path..close();
}

/// Disegna `path` a tratti (trattini) con il pennello dato.
void drawDashedPath(
  Canvas canvas,
  Path path,
  Paint paint, {
  required double dash,
  required double gap,
}) {
  for (final metric in path.computeMetrics()) {
    for (var d = 0.0; d < metric.length; d += dash + gap) {
      final end = math.min(d + dash, metric.length);
      canvas.drawPath(metric.extractPath(d, end), paint);
    }
  }
}

/// Spilla infilata: ombra ellittica, stelo, testa sferica con riflesso.
void paintTactilePin({
  required Canvas canvas,
  required Offset center,
  required double radius,
  required Color fill,
  required Color inkColor,
  required Color highlightColor,
}) {
  canvas
    ..drawOval(
      Rect.fromCenter(
        center: center.translate(radius * 0.55, radius * 1.15),
        width: radius * 2.2,
        height: radius,
      ),
      Paint()
        ..color = PaperComponentMetrics.paperShadowInk.withValues(alpha: 0.28)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.25),
    )
    ..drawLine(
      center,
      center.translate(radius * 0.3, radius * 1.3),
      Paint()
        ..color = PaperComponentMetrics.pinMetalGrey
        ..strokeWidth = radius * 0.3
        ..strokeCap = StrokeCap.round,
    )
    ..drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.4, -0.4),
          colors: [Color.lerp(fill, highlightColor, 0.35)!, fill],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    )
    ..drawCircle(
      center,
      radius,
      Paint()
        ..color = inkColor
        ..strokeWidth = 1.3
        ..style = PaintingStyle.stroke,
    )
    ..drawCircle(
      center.translate(-radius * 0.3, -radius * 0.3),
      radius * 0.22,
      Paint()..color = highlightColor.withValues(alpha: 0.55),
    );
}
