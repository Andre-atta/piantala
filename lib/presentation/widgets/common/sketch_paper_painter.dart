import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';
import 'package:piantala/presentation/widgets/common/paper_depth.dart';

/// Foglio di carta con bordo irregolare, tre ombre sfalsate, contorno a
/// inchiostro e crocette opzionali agli angoli.
class SketchPaperBorderPainter extends CustomPainter {
  const SketchPaperBorderPainter({
    required this.fillColor,
    required this.inkColor,
    required this.seed,
    this.showCropMarks = true,
    this.strokeWidth = PaperComponentMetrics.paperOutlineWidth,
    this.shadowLayers = PaperComponentMetrics.paperShadowLayers,
  });

  final Color fillColor;
  final Color inkColor;
  final int seed;
  final bool showCropMarks;
  final double strokeWidth;
  final List<PaperShadowLayer> shadowLayers;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final path = irregularRectPath(rect, seed: seed);
    paintPaperDepth(canvas, path, layers: shadowLayers);

    final stroke = Paint()
      ..color = inkColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    canvas
      ..drawPath(path, Paint()..color = fillColor)
      ..drawPath(path, stroke);

    if (!showCropMarks) return;

    const overhang = PaperComponentMetrics.cropMarkOverhang;
    canvas
      ..drawLine(
        const Offset(-overhang, 0),
        Offset(size.width + overhang, 0),
        stroke,
      )
      ..drawLine(
        Offset(-overhang, size.height),
        Offset(size.width + overhang, size.height),
        stroke,
      )
      ..drawLine(
        const Offset(0, -overhang),
        Offset(0, size.height + overhang),
        stroke,
      )
      ..drawLine(
        Offset(size.width, -overhang),
        Offset(size.width, size.height + overhang),
        stroke,
      );
  }

  @override
  bool shouldRepaint(SketchPaperBorderPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor ||
      inkColor != oldDelegate.inkColor ||
      seed != oldDelegate.seed ||
      showCropMarks != oldDelegate.showCropMarks ||
      strokeWidth != oldDelegate.strokeWidth ||
      shadowLayers != oldDelegate.shadowLayers;
}
