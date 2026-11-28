import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';

/// Cornice di legno: ombra morbida, quattro lati a gradiente con giunzioni a
/// 45 gradi, venature, vignettatura e contorno.
class CorkboardFramePainter extends CustomPainter {
  const CorkboardFramePainter({required this.inkColor});

  final Color inkColor;

  @override
  void paint(Canvas canvas, Size size) {
    final outer = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(ProfileMetrics.frameRadius),
    );
    const inset = ProfileMetrics.frameBevel;
    final inner = Rect.fromLTRB(
      inset,
      inset,
      size.width - inset,
      size.height - inset,
    );

    for (final layer in ProfileMetrics.frameShadows) {
      canvas.drawRRect(
        outer.shift(Offset(layer.dx, layer.dy)),
        Paint()
          ..color = ProfilePalette.frameShadow.withValues(alpha: layer.opacity)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, layer.blur),
      );
    }

    canvas
      ..save()
      ..clipRRect(outer);

    _paintStrip(
      canvas,
      Path()
        ..moveTo(0, 0)
        ..lineTo(size.width, 0)
        ..lineTo(inner.right, inner.top)
        ..lineTo(inner.left, inner.top)
        ..close(),
      Rect.fromLTWH(0, 0, size.width, inset),
      Alignment.topCenter,
      Alignment.bottomCenter,
      ProfilePalette.woodTopLight,
      ProfilePalette.woodTopDark,
    );
    _paintStrip(
      canvas,
      Path()
        ..moveTo(0, 0)
        ..lineTo(inner.left, inner.top)
        ..lineTo(inner.left, inner.bottom)
        ..lineTo(0, size.height)
        ..close(),
      Rect.fromLTWH(0, 0, inset, size.height),
      Alignment.centerLeft,
      Alignment.centerRight,
      ProfilePalette.woodLeftLight,
      ProfilePalette.woodLeftDark,
    );
    _paintStrip(
      canvas,
      Path()
        ..moveTo(inner.right, inner.top)
        ..lineTo(size.width, 0)
        ..lineTo(size.width, size.height)
        ..lineTo(inner.right, inner.bottom)
        ..close(),
      Rect.fromLTWH(inner.right, 0, inset, size.height),
      Alignment.centerLeft,
      Alignment.centerRight,
      ProfilePalette.woodRightLight,
      ProfilePalette.woodRightDark,
    );
    _paintStrip(
      canvas,
      Path()
        ..moveTo(inner.left, inner.bottom)
        ..lineTo(inner.right, inner.bottom)
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close(),
      Rect.fromLTWH(0, inner.bottom, size.width, inset),
      Alignment.topCenter,
      Alignment.bottomCenter,
      ProfilePalette.woodBottomLight,
      ProfilePalette.woodBottomDark,
    );

    _paintGrain(canvas, size, inner);

    final miter = Paint()
      ..color = ProfilePalette.woodGrain.withValues(alpha: 0.55)
      ..strokeWidth = 0.9
      ..style = PaintingStyle.stroke;
    final ridgeLight = Paint()
      ..color = ProfilePalette.woodHighlight.withValues(alpha: 0.5)
      ..strokeWidth = 0.9
      ..style = PaintingStyle.stroke;
    canvas
      ..drawLine(Offset.zero, inner.topLeft, miter)
      ..drawLine(Offset(size.width, 0), inner.topRight, miter)
      ..drawLine(Offset(0, size.height), inner.bottomLeft, miter)
      ..drawLine(Offset(size.width, size.height), inner.bottomRight, miter)
      ..drawRect(inner.inflate(0.5), miter)
      ..drawLine(inner.topLeft.translate(-1, -1),
          inner.topRight.translate(1, -1), ridgeLight)
      ..drawLine(inner.topLeft.translate(-1, -1),
          inner.bottomLeft.translate(-1, 1), ridgeLight);

    final ring = Path.combine(
      PathOperation.difference,
      Path()..addRRect(outer),
      Path()..addRect(inner),
    );
    canvas
      ..save()
      ..clipPath(ring)
      ..drawRect(
        Offset.zero & size,
        Paint()
          ..shader = RadialGradient(
            radius: 0.9,
            colors: [
              ProfilePalette.clear,
              ProfilePalette.woodGrain.withValues(
                alpha: ProfileMetrics.frameVignetteOpacity,
              ),
            ],
            stops: const [0.55, 1],
          ).createShader(Offset.zero & size),
      )
      ..restore()
      ..restore()
      ..drawRRect(
        outer,
        Paint()
          ..color = inkColor
          ..strokeWidth = ProfileMetrics.frameOutlineWidth
          ..style = PaintingStyle.stroke,
      );
  }

  void _paintStrip(
    Canvas canvas,
    Path path,
    Rect shaderRect,
    Alignment begin,
    Alignment end,
    Color light,
    Color dark,
  ) {
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: begin,
          end: end,
          colors: [light, dark],
        ).createShader(shaderRect),
    );
  }

  void _paintGrain(Canvas canvas, Size size, Rect inner) {
    final random = math.Random(ProfileMetrics.frameGrainSeed);
    final paint = Paint()
      ..strokeWidth = 0.7
      ..style = PaintingStyle.stroke;
    const lines = ProfileMetrics.frameGrainLines;
    const inset = ProfileMetrics.frameBevel;

    for (var i = 0; i < lines; i++) {
      final t = (i + random.nextDouble() * 0.6) / lines;
      final offset = 1 + t * (inset - 2);
      final start = random.nextDouble() * 0.3;
      final end = 1 - random.nextDouble() * 0.3;
      paint.color = ProfilePalette.woodGrain
          .withValues(alpha: 0.10 + random.nextDouble() * 0.12);
      canvas
        ..drawLine(
          Offset(size.width * start, offset),
          Offset(size.width * end, offset),
          paint,
        )
        ..drawLine(
          Offset(size.width * start, size.height - offset),
          Offset(size.width * end, size.height - offset),
          paint,
        )
        ..drawLine(
          Offset(offset, size.height * start),
          Offset(offset, size.height * end),
          paint,
        )
        ..drawLine(
          Offset(size.width - offset, size.height * start),
          Offset(size.width - offset, size.height * end),
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(CorkboardFramePainter oldDelegate) =>
      inkColor != oldDelegate.inkColor;
}
