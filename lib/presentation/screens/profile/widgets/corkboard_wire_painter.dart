import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';
import 'package:piantala/presentation/screens/profile/widgets/paper_depth.dart';

/// Corda con cui è appesa la cornice: filo, chiodo grigio e due anelli.
class CorkboardWirePainter extends CustomPainter {
  const CorkboardWirePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final wire = Path()
      ..moveTo(ProfileMetrics.wireLeft.dx, ProfileMetrics.wireLeft.dy)
      ..cubicTo(
        ProfileMetrics.wireLeftControlA.dx,
        ProfileMetrics.wireLeftControlA.dy,
        ProfileMetrics.wireLeftControlB.dx,
        ProfileMetrics.wireLeftControlB.dy,
        ProfileMetrics.wireApex.dx,
        ProfileMetrics.wireApex.dy,
      )
      ..cubicTo(
        ProfileMetrics.wireRightControlA.dx,
        ProfileMetrics.wireRightControlA.dy,
        ProfileMetrics.wireRightControlB.dx,
        ProfileMetrics.wireRightControlB.dy,
        ProfileMetrics.wireRight.dx,
        ProfileMetrics.wireRight.dy,
      );

    canvas
      ..drawPath(
        wire.shift(const Offset(0, 3)),
        Paint()
          ..color = ProfilePalette.shadowInk.withValues(alpha: 0.18)
          ..style = PaintingStyle.stroke
          ..strokeWidth = ProfileMetrics.wireStrokeWidth
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
      )
      ..drawPath(
        wire,
        Paint()
          ..color = ProfilePalette.wireBase
          ..style = PaintingStyle.stroke
          ..strokeWidth = ProfileMetrics.wireStrokeWidth
          ..strokeCap = StrokeCap.round,
      );
    drawDashedPath(
      canvas,
      wire,
      Paint()
        ..color = ProfilePalette.wireDots
        ..style = PaintingStyle.stroke
        ..strokeWidth = ProfileMetrics.wireDotWidth,
      dash: ProfileMetrics.wireDotDash,
      gap: ProfileMetrics.wireDotGap,
    );

    for (final ring in [ProfileMetrics.ringLeft, ProfileMetrics.ringRight]) {
      canvas
        ..drawCircle(
          ring.translate(1, 2),
          ProfileMetrics.ringRadius,
          Paint()
            ..color = ProfilePalette.shadowInk.withValues(alpha: 0.25)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
        )
        ..drawCircle(
          ring,
          ProfileMetrics.ringRadius,
          Paint()
            ..color = ProfilePalette.metalGrey
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.2,
        )
        ..drawCircle(
          ring,
          ProfileMetrics.ringRadius - 1.1,
          Paint()
            ..color = ProfilePalette.metalDark.withValues(alpha: 0.5)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.6,
        );
    }

    const nail = ProfileMetrics.nailCenter;
    canvas
      ..drawOval(
        Rect.fromCenter(
          center: nail.translate(2, 5),
          width: ProfileMetrics.nailRadius * 2.4,
          height: ProfileMetrics.nailRadius,
        ),
        Paint()
          ..color = ProfilePalette.shadowInk.withValues(alpha: 0.3)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.6),
      )
      ..drawCircle(
        nail,
        ProfileMetrics.nailRadius,
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(-0.4, -0.4),
            colors: [ProfilePalette.metalLight, ProfilePalette.metalGrey],
          ).createShader(
            Rect.fromCircle(center: nail, radius: ProfileMetrics.nailRadius),
          ),
      )
      ..drawCircle(
        nail,
        ProfileMetrics.nailRadius,
        Paint()
          ..color = ProfilePalette.metalDark
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
  }

  @override
  bool shouldRepaint(CorkboardWirePainter oldDelegate) => false;
}
