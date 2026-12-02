import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';
import 'package:piantala/presentation/widgets/common/paper_depth.dart';

/// Spilla da appuntare sui fogli. Il centro della testa coincide con il centro
/// del widget, così si posiziona con il centro desiderato.
class TactilePinDot extends StatelessWidget {
  const TactilePinDot({
    required this.fillColor,
    this.radius = PaperComponentMetrics.tactilePinRadius,
    super.key,
  });

  final Color fillColor;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final side = radius * PaperComponentMetrics.tactilePinBoxFactor;
    return SizedBox(
      width: side,
      height: side,
      child: CustomPaint(
        painter: _PinPainter(
          fillColor: fillColor,
          inkColor: theme.ink,
          highlightColor: theme.cream,
          radius: radius,
        ),
      ),
    );
  }
}

class _PinPainter extends CustomPainter {
  const _PinPainter({
    required this.fillColor,
    required this.inkColor,
    required this.highlightColor,
    required this.radius,
  });

  final Color fillColor;
  final Color inkColor;
  final Color highlightColor;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    paintTactilePin(
      canvas: canvas,
      center: size.center(Offset.zero),
      radius: radius,
      fill: fillColor,
      inkColor: inkColor,
      highlightColor: highlightColor,
    );
  }

  @override
  bool shouldRepaint(_PinPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor ||
      inkColor != oldDelegate.inkColor ||
      highlightColor != oldDelegate.highlightColor ||
      radius != oldDelegate.radius;
}
