import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';

/// Parete d'intonaco dietro la Bacheca: luce morbida dall'alto, grana fine
/// e vignettatura ai bordi. Riempie tutto lo schermo, barra di stato compresa.
class WallBackdrop extends StatelessWidget {
  const WallBackdrop({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const RepaintBoundary(
          child: CustomPaint(painter: _WallPainter()),
        ),
        child,
      ],
    );
  }
}

class _WallPainter extends CustomPainter {
  const _WallPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas
      ..drawRect(rect, Paint()..color = ProfilePalette.wall)
      ..drawRect(
        rect,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(0, -0.5),
            radius: 1.1,
            colors: [
              ProfilePalette.wallLight.withValues(alpha: 0.55),
              ProfilePalette.wallLight.withValues(alpha: 0),
            ],
          ).createShader(rect),
      );

    final random = math.Random(7);

    // Macchie morbide d'intonaco: zone più chiare e più scure.
    for (var i = 0; i < ProfileMetrics.wallBlotchCount; i++) {
      final at = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      final radius = 30 + random.nextDouble() * 70;
      canvas.drawCircle(
        at,
        radius,
        Paint()
          ..color = (i.isEven ? ProfilePalette.wallLight : ProfilePalette.wallShade)
              .withValues(alpha: i.isEven ? 0.22 : 0.10)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.6),
      );
    }

    // Passate di spatola: tratti lunghi e leggeri, quasi orizzontali.
    for (var i = 0; i < ProfileMetrics.wallStrokeCount; i++) {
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
          ..color = (i.isEven ? ProfilePalette.wallLight : ProfilePalette.wallShade)
              .withValues(alpha: i.isEven ? 0.35 : 0.12)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1 + random.nextDouble() * 2.2
          ..strokeCap = StrokeCap.round,
      );
    }

    // Grana fine.
    final light = Paint()
      ..color = ProfilePalette.wallLight.withValues(alpha: 0.6);
    final dark = Paint()
      ..color = ProfilePalette.wallShade.withValues(alpha: 0.22);
    for (var i = 0; i < ProfileMetrics.wallGrainCount; i++) {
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
            ProfilePalette.wallShade.withValues(alpha: 0),
            ProfilePalette.wallShade.withValues(alpha: 0.32),
          ],
          stops: const [0.6, 1],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_WallPainter oldDelegate) => false;
}
