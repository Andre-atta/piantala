import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Parete d'intonaco con luce morbida, grana fine e vignettatura ai bordi.
class WallBackdrop extends StatelessWidget {
  const WallBackdrop({
    required this.child,
    required this.wallColor,
    required this.lightColor,
    required this.shadeColor,
    this.blotchCount = 36,
    this.strokeCount = 90,
    this.grainCount = 1600,
    super.key,
  });

  final Widget child;
  final Color wallColor;
  final Color lightColor;
  final Color shadeColor;
  final int blotchCount;
  final int strokeCount;
  final int grainCount;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: CustomPaint(
            painter: _WallPainter(
              wallColor: wallColor,
              lightColor: lightColor,
              shadeColor: shadeColor,
              blotchCount: blotchCount,
              strokeCount: strokeCount,
              grainCount: grainCount,
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _WallPainter extends CustomPainter {
  const _WallPainter({
    required this.wallColor,
    required this.lightColor,
    required this.shadeColor,
    required this.blotchCount,
    required this.strokeCount,
    required this.grainCount,
  });

  final Color wallColor;
  final Color lightColor;
  final Color shadeColor;
  final int blotchCount;
  final int strokeCount;
  final int grainCount;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas
      ..drawRect(rect, Paint()..color = wallColor)
      ..drawRect(
        rect,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(0, -0.5),
            radius: 1.1,
            colors: [
              lightColor.withValues(alpha: 0.55),
              lightColor.withValues(alpha: 0),
            ],
          ).createShader(rect),
      );

    final random = math.Random(7);

    // Macchie morbide d'intonaco: zone più chiare e più scure.
    for (var i = 0; i < blotchCount; i++) {
      final at = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      final radius = 30 + random.nextDouble() * 70;
      canvas.drawCircle(
        at,
        radius,
        Paint()
          ..color = (i.isEven ? lightColor : shadeColor).withValues(
            alpha: i.isEven ? 0.22 : 0.10,
          )
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.6),
      );
    }

    // Passate di spatola: tratti lunghi e leggeri, quasi orizzontali.
    for (var i = 0; i < strokeCount; i++) {
      final start = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      final length = 40 + random.nextDouble() * 90;
      final bend = (random.nextDouble() - 0.5) * 14;
      final path = Path()
        ..moveTo(start.dx, start.dy)
        ..quadraticBezierTo(
          start.dx + length / 2,
          start.dy + bend,
          start.dx + length,
          start.dy + bend / 3,
        );
      canvas.drawPath(
        path,
        Paint()
          ..color = (i.isEven ? lightColor : shadeColor).withValues(
            alpha: i.isEven ? 0.35 : 0.12,
          )
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1 + random.nextDouble() * 2.2
          ..strokeCap = StrokeCap.round,
      );
    }

    // Grana fine.
    final light = Paint()..color = lightColor.withValues(alpha: 0.6);
    final dark = Paint()..color = shadeColor.withValues(alpha: 0.22);
    for (var i = 0; i < grainCount; i++) {
      final at = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      canvas.drawCircle(
        at,
        0.5 + random.nextDouble() * 1.1,
        i.isEven ? light : dark,
      );
    }

    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          radius: 0.95,
          colors: [
            shadeColor.withValues(alpha: 0),
            shadeColor.withValues(alpha: 0.32),
          ],
          stops: const [0.6, 1],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_WallPainter oldDelegate) =>
      wallColor != oldDelegate.wallColor ||
      lightColor != oldDelegate.lightColor ||
      shadeColor != oldDelegate.shadeColor ||
      blotchCount != oldDelegate.blotchCount ||
      strokeCount != oldDelegate.strokeCount ||
      grainCount != oldDelegate.grainCount;
}
