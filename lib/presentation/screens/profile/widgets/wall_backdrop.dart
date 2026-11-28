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
    final light = Paint()
      ..color = ProfilePalette.wallLight.withValues(alpha: 0.5);
    final dark = Paint()
      ..color = ProfilePalette.wallShade.withValues(alpha: 0.16);
    for (var i = 0; i < ProfileMetrics.wallGrainCount; i++) {
      final at = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      canvas.drawCircle(at, 0.5 + random.nextDouble() * 0.9,
          i.isEven ? light : dark);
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
