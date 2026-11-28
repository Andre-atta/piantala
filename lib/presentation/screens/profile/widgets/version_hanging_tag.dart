import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/domain/entities/user_entity.dart';
import 'package:piantala/presentation/providers/user_tier_providers.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/widgets/paper_depth.dart';
import 'package:piantala/presentation/screens/profile/widgets/tactile_pin_dot.dart';

/// Etichetta «Versione» appesa a una spilla con un filo.
class VersionHangingTag extends ConsumerWidget {
  const VersionHangingTag({
    required this.title,
    required this.version,
    super.key,
  });

  final String title;
  final String version;


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.piantala;
    final isPro = ref.watch(userTierProvider).valueOrNull == UserTier.pro;
    const pinSide = ProfileMetrics.pinRadius * ProfileMetrics.pinBoxFactor;

    return Semantics(
      label: '$title $version',
      child: SizedBox(
        width: ProfileMetrics.versionWidth,
        height: ProfileMetrics.versionHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _VersionTagPainter(
                  fillColor: theme.paperTan,
                  holeFillColor: theme.floor,
                  inkColor: theme.ink,
                ),
              ),
            ),
            Positioned(
              left: ProfileMetrics.versionTagLeft,
              top: ProfileMetrics.versionTagTop,
              width: ProfileMetrics.versionTagWidth,
              height: ProfileMetrics.versionTagHeight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(4, 24, 4, 4),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: theme.label.copyWith(
                          fontSize: ProfileMetrics.versionTitleFontSize,
                          color: theme.softInk,
                        ),
                      ),
                      Text(
                        isPro ? '$version 🌿' : version,
                        textAlign: TextAlign.center,
                        style: theme.body.copyWith(
                          fontSize: ProfileMetrics.versionNumberFontSize,
                          color: theme.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: ProfileMetrics.versionPinCenter.dx - pinSide / 2,
              top: ProfileMetrics.versionPinCenter.dy - pinSide / 2,
              child: TactilePinDot(fillColor: theme.deepGreen),
            ),
          ],
        ),
      ),
    );
  }
}

class _VersionTagPainter extends CustomPainter {
  const _VersionTagPainter({
    required this.fillColor,
    required this.holeFillColor,
    required this.inkColor,
  });

  final Color fillColor;
  final Color holeFillColor;
  final Color inkColor;

  @override
  void paint(Canvas canvas, Size size) {
    const left = ProfileMetrics.versionTagLeft;
    const top = ProfileMetrics.versionTagTop;
    const width = ProfileMetrics.versionTagWidth;
    const height = ProfileMetrics.versionTagHeight;
    const cut = ProfileMetrics.versionTagCut;

    final tag = Path()
      ..moveTo(left + cut, top)
      ..lineTo(left + width - cut, top)
      ..lineTo(left + width, top + cut)
      ..lineTo(left + width, top + height)
      ..lineTo(left, top + height)
      ..lineTo(left, top + cut)
      ..close();

    paintPaperDepth(canvas, tag);

    final stroke = Paint()
      ..color = inkColor
      ..strokeWidth = ProfileMetrics.paperOutlineWidth
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    canvas
      ..drawPath(tag, Paint()..color = fillColor)
      ..drawPath(tag, stroke)
      ..drawLine(
        ProfileMetrics.versionPinCenter,
        ProfileMetrics.versionHoleCenter,
        Paint()
          ..color = inkColor.withValues(alpha: 0.6)
          ..strokeWidth = 0.8,
      )
      ..drawCircle(
        ProfileMetrics.versionHoleCenter,
        ProfileMetrics.versionHoleRadius,
        Paint()..color = holeFillColor,
      )
      ..drawCircle(
        ProfileMetrics.versionHoleCenter,
        ProfileMetrics.versionHoleRadius,
        stroke,
      );
  }

  @override
  bool shouldRepaint(_VersionTagPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor ||
          holeFillColor != oldDelegate.holeFillColor ||
          inkColor != oldDelegate.inkColor;
}
