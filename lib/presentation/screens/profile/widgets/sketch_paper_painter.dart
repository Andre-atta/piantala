import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/widgets/paper_depth.dart';

/// Foglio di carta con bordo irregolare, tre ombre sfalsate, contorno a
/// inchiostro e le crocette agli angoli del design.
class SketchPaperBorderPainter extends CustomPainter {
  const SketchPaperBorderPainter({
    required this.fillColor,
    required this.inkColor,
    required this.seed,
  });

  final Color fillColor;
  final Color inkColor;
  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final path = irregularRectPath(rect, seed: seed);
    paintPaperDepth(canvas, path);

    const overhang = ProfileMetrics.cropMarkOverhang;
    final stroke = Paint()
      ..color = inkColor
      ..strokeWidth = ProfileMetrics.paperOutlineWidth
      ..style = PaintingStyle.stroke;

    canvas
      ..drawPath(path, Paint()..color = fillColor)
      ..drawPath(path, stroke)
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
      seed != oldDelegate.seed;
}
