import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';

/// Superficie di sughero: base, macchie morbide, granulosità deterministica
/// e ombra interna sui quattro lati.
class CorkboardSurfacePainter extends CustomPainter {
  const CorkboardSurfacePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final clip = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(ProfileMetrics.corkRadius),
    );
    canvas
      ..save()
      ..clipRRect(clip)
      ..drawRect(rect, Paint()..color = ProfilePalette.cork);

    final random = math.Random(ProfileMetrics.corkSeed);

    for (var i = 0; i < ProfileMetrics.corkPatchCount; i++) {
      final light = i.isEven;
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(
            random.nextDouble() * size.width,
            random.nextDouble() * size.height,
          ),
          width: 40 + random.nextDouble() * 70,
          height: 30 + random.nextDouble() * 60,
        ),
        Paint()
          ..color = (light ? ProfilePalette.corkLight : ProfilePalette.corkDark)
              .withValues(alpha: 0.10)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14),
      );
    }

    for (var i = 0; i < ProfileMetrics.corkSpeckCount; i++) {
      final dark = random.nextBool();
      final radius = 0.5 + random.nextDouble() * 1.7;
      canvas.drawCircle(
        Offset(
          random.nextDouble() * size.width,
          random.nextDouble() * size.height,
        ),
        radius,
        Paint()
          ..color = (dark ? ProfilePalette.corkDark : ProfilePalette.corkLight)
              .withValues(alpha: 0.18 + random.nextDouble() * 0.22),
      );
    }

    _paintInnerShadow(canvas, size);
    canvas.restore();
  }

  void _paintInnerShadow(Canvas canvas, Size size) {
    Paint gradient(
      Rect rect,
      Alignment begin,
      Alignment end,
      double opacity,
    ) {
      return Paint()
        ..shader = LinearGradient(
          begin: begin,
          end: end,
          colors: [
            ProfilePalette.corkShade.withValues(alpha: opacity),
            ProfilePalette.clear,
          ],
        ).createShader(rect);
    }

    final top = Rect.fromLTWH(0, 0, size.width, 12);
    final left = Rect.fromLTWH(0, 0, 10, size.height);
    final right = Rect.fromLTWH(size.width - 8, 0, 8, size.height);
    final bottom = Rect.fromLTWH(0, size.height - 8, size.width, 8);
    canvas
      ..drawRect(
        top,
        gradient(top, Alignment.topCenter, Alignment.bottomCenter, 0.42),
      )
      ..drawRect(
        left,
        gradient(left, Alignment.centerLeft, Alignment.centerRight, 0.34),
      )
      ..drawRect(
        right,
        gradient(right, Alignment.centerRight, Alignment.centerLeft, 0.22),
      )
      ..drawRect(
        bottom,
        gradient(bottom, Alignment.bottomCenter, Alignment.topCenter, 0.22),
      );
  }

  @override
  bool shouldRepaint(CorkboardSurfacePainter oldDelegate) => false;
}
