import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';

/// Disegna un nastro adesivo di carta centrato in [center] con dimensioni,
/// opacità, rotazione e bordo seghettato opzionale configurabili.
void paintPaperTape({
  required Canvas canvas,
  required Offset center,
  required double width,
  required double height,
  required Color fillColor,
  required Color borderColor,
  double rotationDegrees = PaperComponentMetrics.tapeRotationDegrees,
  double fillOpacity = 1.0,
  double borderOpacity = 1.0,
  double strokeWidth = AppStroke.hairline,
  bool serrated = false,
}) {
  final halfWidth = width / 2;
  final halfHeight = height / 2;
  final Path path;
  if (serrated) {
    final sx = width / 116;
    final sy = height / 30;
    final cornerInset = 3 * sx;
    final toothA = 5 * sx;
    final toothB = 4 * sx;
    path = Path()
      ..moveTo(-halfWidth + cornerInset, -halfHeight)
      ..lineTo(halfWidth - cornerInset, -halfHeight)
      ..lineTo(halfWidth - toothA, -halfHeight + 4 * sy)
      ..lineTo(halfWidth, -halfHeight + 8 * sy)
      ..lineTo(halfWidth - toothB, -halfHeight + 12 * sy)
      ..lineTo(halfWidth, -halfHeight + 16 * sy)
      ..lineTo(halfWidth - toothA, -halfHeight + 20 * sy)
      ..lineTo(halfWidth, -halfHeight + 24 * sy)
      ..lineTo(halfWidth - cornerInset, halfHeight)
      ..lineTo(-halfWidth + cornerInset, halfHeight)
      ..lineTo(-halfWidth + toothA, halfHeight - 4 * sy)
      ..lineTo(-halfWidth, halfHeight - 8 * sy)
      ..lineTo(-halfWidth + toothB, halfHeight - 12 * sy)
      ..lineTo(-halfWidth, halfHeight - 16 * sy)
      ..lineTo(-halfWidth + toothA, halfHeight - 20 * sy)
      ..lineTo(-halfWidth, halfHeight - 24 * sy)
      ..close();
  } else {
    path = Path()
      ..addRect(
        Rect.fromCenter(center: Offset.zero, width: width, height: height),
      );
  }

  canvas
    ..save()
    ..translate(center.dx, center.dy)
    ..rotate(rotationDegrees * math.pi / 180)
    ..drawPath(
      path,
      Paint()
        ..color = fillColor.withValues(alpha: fillOpacity)
        ..style = PaintingStyle.fill,
    )
    ..drawPath(
      path,
      Paint()
        ..color = borderColor.withValues(alpha: borderOpacity)
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    )
    ..restore();
}

/// Nastro adesivo di carta riusabile come widget.
class PaperTape extends StatelessWidget {
  const PaperTape({
    this.width = PaperComponentMetrics.tapeWidth,
    this.height = PaperComponentMetrics.tapeHeight,
    this.rotationDegrees = PaperComponentMetrics.tapeRotationDegrees,
    this.fillColor,
    this.borderColor,
    this.fillOpacity = 1.0,
    this.borderOpacity = 1.0,
    this.strokeWidth = AppStroke.hairline,
    this.serrated = false,
    super.key,
  });

  final double width;
  final double height;
  final double rotationDegrees;
  final Color? fillColor;
  final Color? borderColor;
  final double fillOpacity;
  final double borderOpacity;
  final double strokeWidth;
  final bool serrated;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _PaperTapePainter(
          fillColor: fillColor ?? theme.sproutGreen,
          borderColor: borderColor ?? theme.ink,
          rotationDegrees: rotationDegrees,
          fillOpacity: fillOpacity,
          borderOpacity: borderOpacity,
          strokeWidth: strokeWidth,
          serrated: serrated,
        ),
      ),
    );
  }
}

class _PaperTapePainter extends CustomPainter {
  const _PaperTapePainter({
    required this.fillColor,
    required this.borderColor,
    required this.rotationDegrees,
    required this.fillOpacity,
    required this.borderOpacity,
    required this.strokeWidth,
    required this.serrated,
  });

  final Color fillColor;
  final Color borderColor;
  final double rotationDegrees;
  final double fillOpacity;
  final double borderOpacity;
  final double strokeWidth;
  final bool serrated;

  @override
  void paint(Canvas canvas, Size size) {
    paintPaperTape(
      canvas: canvas,
      center: size.center(Offset.zero),
      width: size.width,
      height: size.height,
      fillColor: fillColor,
      borderColor: borderColor,
      rotationDegrees: rotationDegrees,
      fillOpacity: fillOpacity,
      borderOpacity: borderOpacity,
      strokeWidth: strokeWidth,
      serrated: serrated,
    );
  }

  @override
  bool shouldRepaint(_PaperTapePainter oldDelegate) =>
      fillColor != oldDelegate.fillColor ||
      borderColor != oldDelegate.borderColor ||
      rotationDegrees != oldDelegate.rotationDegrees ||
      fillOpacity != oldDelegate.fillOpacity ||
      borderOpacity != oldDelegate.borderOpacity ||
      strokeWidth != oldDelegate.strokeWidth ||
      serrated != oldDelegate.serrated;
}
