import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';
import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';
import 'package:piantala/presentation/widgets/common/paper_tape.dart';
import 'package:piantala/presentation/widgets/common/sketch_paper_painter.dart';
import 'package:piantala/presentation/widgets/common/tactile_pin_dot.dart';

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
    const pinSide =
        AddPlantMetrics.placeRoomPinRadius *
        PaperComponentMetrics.tactilePinBoxFactor;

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
                  painter: SketchPaperBorderPainter(
                    fillColor: theme.cream,
                    inkColor: theme.ink,
                    seed: name.hashCode,
                    showCropMarks: false,
                    strokeWidth: AddPlantMetrics.placeRoomCardBorderWidth,
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    clipBehavior: Clip.none,
                    children: [
                      if (selected) ...[
                        Positioned(
                          left:
                              AddPlantMetrics.placeRoomPinCenter.dx -
                              pinSide / 2,
                          top:
                              AddPlantMetrics.placeRoomPinCenter.dy -
                              pinSide / 2,
                          child: TactilePinDot(
                            fillColor: theme.terracotta,
                            radius: AddPlantMetrics.placeRoomPinRadius,
                          ),
                        ),
                        Positioned(
                          right: AddPlantMetrics.placeRoomSelectionBadgeRight,
                          top: AddPlantMetrics.placeRoomSelectionBadgeTop,
                          width: AddPlantMetrics.placeRoomSelectionBadgeSize,
                          height: AddPlantMetrics.placeRoomSelectionBadgeSize,
                          child: CustomPaint(
                            painter: _CheckBadgePainter(
                              sprout: theme.sproutGreen,
                              deepGreen: theme.deepGreen,
                            ),
                          ),
                        ),
                      ] else
                        Positioned(
                          left: AddPlantMetrics.placeRoomRibbonLeft,
                          top: AddPlantMetrics.placeRoomRibbonTop,
                          child: PaperTape(
                            width: AddPlantMetrics.placeRoomRibbonWidth,
                            fillColor: theme.sproutGreen,
                            borderColor: theme.ink,
                            borderOpacity:
                                AddPlantMetrics.placeRoomRibbonBorderOpacity,
                          ),
                        ),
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

class _CheckBadgePainter extends CustomPainter {
  const _CheckBadgePainter({required this.sprout, required this.deepGreen});

  final Color sprout;
  final Color deepGreen;

  @override
  void paint(Canvas canvas, Size size) {
    final badgeCenter = size.center(Offset.zero);
    final radius = size.width / 2;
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

  @override
  bool shouldRepaint(_CheckBadgePainter oldDelegate) =>
      sprout != oldDelegate.sprout || deepGreen != oldDelegate.deepGreen;
}
