import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';

class PaperFieldUnderline extends StatelessWidget {
  const PaperFieldUnderline({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    return SizedBox(
      height: PaperComponentMetrics.paperFieldWavyUnderlineHeight,
      width: double.infinity,
      child: CustomPaint(
        painter: _PaperFieldUnderlinePainter(
          color: theme.ink.withValues(
            alpha: PaperComponentMetrics.paperFieldWavyUnderlineOpacity,
          ),
        ),
      ),
    );
  }
}

class _PaperFieldUnderlinePainter extends CustomPainter {
  const _PaperFieldUnderlinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX =
        size.width / PaperComponentMetrics.paperFieldWavyViewBoxWidth;
    const points = PaperComponentMetrics.paperFieldWavyPathPoints;
    final path = Path()
      ..moveTo(points[0].dx * scaleX, points[0].dy)
      ..cubicTo(
        points[1].dx * scaleX,
        points[1].dy,
        points[2].dx * scaleX,
        points[2].dy,
        points[3].dx * scaleX,
        points[3].dy,
      )
      ..cubicTo(
        points[4].dx * scaleX,
        points[4].dy,
        points[5].dx * scaleX,
        points[5].dy,
        points[6].dx * scaleX,
        points[6].dy,
      )
      ..cubicTo(
        points[7].dx * scaleX,
        points[7].dy,
        points[8].dx * scaleX,
        points[8].dy,
        points[9].dx * scaleX,
        points[9].dy,
      );
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = PaperComponentMetrics.paperFieldWavyUnderlineWidth
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(_PaperFieldUnderlinePainter oldDelegate) =>
      color != oldDelegate.color;
}
