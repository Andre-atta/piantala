import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/widgets/paper_depth.dart';

/// Disco di stato: pieno con spunta se attivo, tratteggiato se no.
class PermissionStatusDisc extends StatelessWidget {
  const PermissionStatusDisc({required this.active, super.key});

  final bool active;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    return SizedBox(
      width: ProfileMetrics.permissionsDiscSize,
      height: ProfileMetrics.permissionsDiscSize,
      child: CustomPaint(
        painter: _DiscPainter(
          active: active,
          fillColor: theme.sproutGreen,
          inkColor: theme.ink,
        ),
        child: active
            ? Center(
                child: Icon(
                  Icons.check,
                  size: ProfileMetrics.permissionsDiscCheckSize,
                  color: theme.deepGreen,
                ),
              )
            : null,
      ),
    );
  }
}

class _DiscPainter extends CustomPainter {
  const _DiscPainter({
    required this.active,
    required this.fillColor,
    required this.inkColor,
  });

  final bool active;
  final Color fillColor;
  final Color inkColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - AppStroke.hairline;
    final strokePaint = Paint()
      ..color = inkColor
      ..strokeWidth = AppStroke.fine
      ..style = PaintingStyle.stroke;

    if (active) {
      canvas
        ..drawCircle(center, radius, Paint()..color = fillColor)
        ..drawCircle(center, radius, strokePaint);
      return;
    }

    drawDashedPath(
      canvas,
      Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
      strokePaint,
      dash: ProfileMetrics.permissionsDashLength,
      gap: ProfileMetrics.permissionsDashGap,
    );
  }

  @override
  bool shouldRepaint(_DiscPainter oldDelegate) =>
      active != oldDelegate.active ||
      fillColor != oldDelegate.fillColor ||
      inkColor != oldDelegate.inkColor;
}
