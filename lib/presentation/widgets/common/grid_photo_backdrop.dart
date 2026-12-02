import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';

class GridPhotoBackdrop extends StatelessWidget {
  const GridPhotoBackdrop({this.child, super.key});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;

    return Transform.rotate(
      angle: AddPlantMetrics.photoGridRotationDegrees * math.pi / 180,
      child: CustomPaint(
        painter: _PhotoGridBackgroundPainter(
          fillColor: theme.cream,
          lineColor: theme.ink.withValues(
            alpha: AddPlantMetrics.photoGridLineOpacity,
          ),
        ),
        foregroundPainter: _PhotoGridLinesPainter(borderColor: theme.ink),
        child: child,
      ),
    );
  }
}

class _PhotoGridBackgroundPainter extends CustomPainter {
  const _PhotoGridBackgroundPainter({
    required this.fillColor,
    required this.lineColor,
  });

  final Color fillColor;
  final Color lineColor;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = fillColor);
    final gridPaint = Paint()
      ..color = lineColor
      ..strokeWidth = AddPlantMetrics.photoGridBorderWidth;
    for (
      var x = AddPlantMetrics.photoGridCellWidth;
      x < size.width;
      x += AddPlantMetrics.photoGridCellWidth
    ) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (
      var y = AddPlantMetrics.photoGridCellHeight;
      y < size.height;
      y += AddPlantMetrics.photoGridCellHeight
    ) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(_PhotoGridBackgroundPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor || lineColor != oldDelegate.lineColor;
}

class _PhotoGridLinesPainter extends CustomPainter {
  const _PhotoGridLinesPainter({required this.borderColor});

  final Color borderColor;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      (Offset.zero & size).deflate(AddPlantMetrics.photoGridBorderWidth / 2),
      Paint()
        ..color = borderColor
        ..strokeWidth = AddPlantMetrics.photoGridBorderWidth
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(_PhotoGridLinesPainter oldDelegate) =>
      borderColor != oldDelegate.borderColor;
}
