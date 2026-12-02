import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/widgets/common/add_plant_metrics.dart';

class AddPlantRoomCard extends StatelessWidget {
  const AddPlantRoomCard({
    required this.name,
    required this.exposure,
    required this.selected,
    required this.rotationDegrees,
    required this.onSelected,
    super.key,
  });

  final String name;
  final String exposure;
  final bool selected;
  final double rotationDegrees;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    return Semantics(
      container: true,
      inMutuallyExclusiveGroup: true,
      checked: selected,
      label: '$name, $exposure',
      onTap: onSelected,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onSelected,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AddPlantMetrics.placeRoomCardWidth,
            ),
            child: SizedBox(
              width: double.infinity,
              height: AddPlantMetrics.placeRoomCardHeight,
              child: Transform.rotate(
                angle: rotationDegrees * math.pi / 180,
                child: CustomPaint(
                  painter: _AddPlantRoomCardPainter(
                    paper: theme.cream,
                    ink: theme.ink,
                    deepGreen: theme.deepGreen,
                    sprout: theme.sproutGreen,
                    terracotta: theme.terracotta,
                    selected: selected,
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Positioned(
                        left: AddPlantMetrics.placeRoomNameLeft,
                        top: AddPlantMetrics.placeRoomNameTop,
                        right: AddPlantMetrics.placeRoomNameTextRightInset,
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.h1.copyWith(
                            color: theme.deepGreen,
                            fontSize: AddPlantMetrics.placeRoomNameFontSize,
                            height: AddPlantMetrics.placeRoomNameLineHeight,
                          ),
                        ),
                      ),
                      Positioned(
                        left: AddPlantMetrics.placeRoomNameLeft,
                        top: AddPlantMetrics.placeRoomExposureTop,
                        right: AddPlantMetrics.placeRoomNameTextRightInset,
                        child: Text(
                          exposure,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.body.copyWith(
                            color: theme.softInk,
                            fontSize: AddPlantMetrics.placeRoomExposureFontSize,
                            height: AddPlantMetrics.placeRoomExposureLineHeight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AddPlantRoomCardPainter extends CustomPainter {
  const _AddPlantRoomCardPainter({
    required this.paper,
    required this.ink,
    required this.deepGreen,
    required this.sprout,
    required this.terracotta,
    required this.selected,
  });

  final Color paper;
  final Color ink;
  final Color deepGreen;
  final Color sprout;
  final Color terracotta;
  final bool selected;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 3)
      ..lineTo(size.width * 0.06, 1)
      ..lineTo(size.width * 0.14, 3)
      ..lineTo(size.width * 0.22, 1)
      ..lineTo(size.width * 0.31, 3)
      ..lineTo(size.width * 0.4, 1)
      ..lineTo(size.width * 0.49, 3)
      ..lineTo(size.width * 0.6, 1)
      ..lineTo(size.width * 0.69, 3)
      ..lineTo(size.width * 0.79, 1)
      ..lineTo(size.width * 0.89, 3)
      ..lineTo(size.width, 1)
      ..lineTo(size.width - 1, size.height * 0.32)
      ..lineTo(size.width, size.height * 0.42)
      ..lineTo(size.width - 1, size.height * 0.54)
      ..lineTo(size.width, size.height * 0.66)
      ..lineTo(size.width - 1, size.height * 0.77)
      ..lineTo(size.width, size.height * 0.9)
      ..lineTo(size.width - 2, size.height - 2)
      ..lineTo(size.width * 0.88, size.height - 1)
      ..lineTo(size.width * 0.78, size.height - 3)
      ..lineTo(size.width * 0.68, size.height - 1)
      ..lineTo(size.width * 0.58, size.height - 3)
      ..lineTo(size.width * 0.48, size.height - 1)
      ..lineTo(size.width * 0.38, size.height - 3)
      ..lineTo(size.width * 0.28, size.height - 1)
      ..lineTo(size.width * 0.18, size.height - 3)
      ..lineTo(size.width * 0.08, size.height - 1)
      ..lineTo(1, size.height - 2)
      ..lineTo(0, size.height * 0.78)
      ..lineTo(1, size.height * 0.65)
      ..lineTo(0, size.height * 0.53)
      ..lineTo(1, size.height * 0.4)
      ..lineTo(0, size.height * 0.28)
      ..close();
    canvas
      ..drawPath(path, Paint()..color = paper)
      ..drawPath(
        path,
        Paint()
          ..color = ink
          ..strokeWidth = AddPlantMetrics.placeRoomCardBorderWidth
          ..style = PaintingStyle.stroke,
      );
    if (selected) {
      _paintPin(canvas);
      _paintCheckBadge(canvas, size);
    } else {
      _paintRibbon(canvas);
    }
  }

  void _paintPin(Canvas canvas) {
    const center = AddPlantMetrics.placeRoomPinCenter;
    canvas
      ..drawCircle(
        center,
        AddPlantMetrics.placeRoomPinRadius,
        Paint()..color = terracotta,
      )
      ..drawCircle(
        center,
        AddPlantMetrics.placeRoomPinRadius,
        Paint()
          ..color = ink
          ..strokeWidth = AddPlantMetrics.placeRoomPinBorderWidth
          ..style = PaintingStyle.stroke,
      );
  }

  void _paintCheckBadge(Canvas canvas, Size size) {
    final badgeCenter = Offset(
      size.width -
          AddPlantMetrics.placeRoomSelectionBadgeRight -
          AddPlantMetrics.placeRoomSelectionBadgeSize / 2,
      AddPlantMetrics.placeRoomSelectionBadgeTop +
          AddPlantMetrics.placeRoomSelectionBadgeSize / 2,
    );
    const radius = AddPlantMetrics.placeRoomSelectionBadgeSize / 2;
    canvas
      ..drawCircle(badgeCenter, radius, Paint()..color = sprout)
      ..drawCircle(
        badgeCenter,
        radius,
        Paint()
          ..color = deepGreen
          ..strokeWidth = AddPlantMetrics.placeRoomSelectionBadgeBorderWidth
          ..style = PaintingStyle.stroke,
      );
    final check = Path()
      ..moveTo(badgeCenter.dx - radius * 0.36, badgeCenter.dy)
      ..lineTo(badgeCenter.dx - radius * 0.08, badgeCenter.dy + radius * 0.25)
      ..lineTo(badgeCenter.dx + radius * 0.4, badgeCenter.dy - radius * 0.3);
    canvas.drawPath(
      check,
      Paint()
        ..color = deepGreen
        ..strokeWidth = AddPlantMetrics.placeRoomSelectionCheckWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  void _paintRibbon(Canvas canvas) {
    const center = Offset(
      AddPlantMetrics.placeRoomRibbonLeft +
          AddPlantMetrics.placeRoomRibbonWidth / 2,
      AddPlantMetrics.placeRoomRibbonTop +
          AddPlantMetrics.placeRoomRibbonHeight / 2,
    );
    final rect = Rect.fromCenter(
      center: center,
      width: AddPlantMetrics.placeRoomRibbonWidth,
      height: AddPlantMetrics.placeRoomRibbonHeight,
    );
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(AddPlantMetrics.placeRoomRibbonRotationDegrees * math.pi / 180)
      ..drawRect(rect.shift(-center), Paint()..color = sprout)
      ..drawRect(
        rect.shift(-center),
        Paint()
          ..color = ink.withValues(
            alpha: AddPlantMetrics.placeRoomRibbonBorderOpacity,
          )
          ..strokeWidth = AddPlantMetrics.placeRoomRibbonBorderWidth
          ..style = PaintingStyle.stroke,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_AddPlantRoomCardPainter oldDelegate) =>
      paper != oldDelegate.paper ||
      ink != oldDelegate.ink ||
      deepGreen != oldDelegate.deepGreen ||
      sprout != oldDelegate.sprout ||
      terracotta != oldDelegate.terracotta ||
      selected != oldDelegate.selected;
}
