import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';
import 'package:piantala/presentation/screens/profile/widgets/paper_depth.dart';
import 'package:piantala/presentation/screens/profile/widgets/tactile_pin_dot.dart';

/// Post-it giallo con l'orario del promemoria mattutino.
class ReminderPostIt extends StatelessWidget {
  const ReminderPostIt({
    required this.title,
    required this.timeText,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final String title;
  final String timeText;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    const pinSide = ProfileMetrics.pinRadius * ProfileMetrics.pinBoxFactor;

    return Semantics(
      button: true,
      label: '$title, $timeText, $subtitle',
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: ProfileMetrics.postItSize,
          height: ProfileMetrics.postItSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _PostItPainter(
                    fillColor: theme.postIt,
                    inkColor: theme.ink,
                  ),
                ),
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    ProfileMetrics.postItPadding,
                    ProfileMetrics.postItPadding + 8,
                    ProfileMetrics.postItPadding,
                    ProfileMetrics.postItPadding,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.topLeft,
                    child: SizedBox(
                      width: ProfileMetrics.postItSize -
                          2 * ProfileMetrics.postItPadding,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.body.copyWith(
                              fontSize: ProfileMetrics.postItTitleFontSize,
                              color: theme.ink,
                            ),
                          ),
                          const SizedBox(height: ProfileMetrics.postItGap),
                          Text(
                            timeText,
                            style: theme.body.copyWith(
                              fontSize: ProfileMetrics.postItTimeFontSize,
                              height: 1,
                              color: theme.ink,
                            ),
                          ),
                          const SizedBox(height: ProfileMetrics.postItGap),
                          Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.label.copyWith(
                              fontSize: ProfileMetrics.postItSubtitleFontSize,
                              color: theme.softInk,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: (ProfileMetrics.postItSize - pinSide) / 2,
                top: ProfileMetrics.postItPinCenterY - pinSide / 2,
                child: TactilePinDot(fillColor: theme.terracotta),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PostItPainter extends CustomPainter {
  const _PostItPainter({required this.fillColor, required this.inkColor});

  final Color fillColor;
  final Color inkColor;

  @override
  void paint(Canvas canvas, Size size) {
    const fold = ProfileMetrics.postItFold;
    final body = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - fold)
      ..lineTo(size.width - fold, size.height)
      ..lineTo(0, size.height)
      ..close();
    final foldPath = Path()
      ..moveTo(size.width - fold, size.height)
      ..lineTo(size.width - fold, size.height - fold)
      ..lineTo(size.width, size.height - fold)
      ..close();

    paintPaperDepth(canvas, body);

    final outline = Paint()
      ..color = inkColor.withValues(alpha: 0.55)
      ..strokeWidth = 1
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    canvas
      ..drawPath(body, Paint()..color = fillColor)
      ..drawPath(body, outline)
      ..drawPath(
        foldPath.shift(const Offset(1.5, 2)),
        Paint()
          ..color = ProfilePalette.shadowInk.withValues(alpha: 0.2)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
      )
      ..drawPath(foldPath, Paint()..color = ProfilePalette.postItFold)
      ..drawPath(foldPath, outline)
      ..drawLine(
        Offset(size.width - fold + 3, size.height - fold + 3),
        Offset(size.width - 4, size.height - fold + 2),
        Paint()
          ..color = ProfilePalette.tapeShine
          ..strokeWidth = 1.2,
      );
  }

  @override
  bool shouldRepaint(_PostItPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor || inkColor != oldDelegate.inkColor;
}
