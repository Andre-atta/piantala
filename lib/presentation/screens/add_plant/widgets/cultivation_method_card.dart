import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';

enum CultivationMethod { soil, hydro }

class CultivationMethodCard extends StatelessWidget {
  const CultivationMethodCard({
    required this.method,
    required this.label,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final CultivationMethod method;
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final rotation = method == CultivationMethod.soil
        ? AddPlantMetrics.placeCultivationCardRotationDegrees.first
        : AddPlantMetrics.placeCultivationCardRotationDegrees.last;
    return Semantics(
      container: true,
      inMutuallyExclusiveGroup: true,
      checked: selected,
      label: label,
      onTap: onSelected,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onSelected,
          child: SizedBox(
            width: AddPlantMetrics.placeCultivationCardWidth,
            height: AddPlantMetrics.placeCultivationCardHeight,
            child: Transform.rotate(
              angle: rotation * math.pi / 180,
              child: CustomPaint(
                painter: _CultivationCardPainter(
                  selected: selected,
                  paper: theme.cream,
                  ink: theme.ink,
                  deepGreen: theme.deepGreen,
                  sprout: theme.sproutGreen,
                ),
                child: Column(
                  children: [
                    const SizedBox(
                      height: AddPlantMetrics.placeCultivationCardContentTop,
                    ),
                    SizedBox(
                      width: AddPlantMetrics.placeCultivationIconWidth,
                      height: AddPlantMetrics.placeCultivationIconHeight,
                      child: CustomPaint(
                        painter: _CultivationIconPainter(
                          method: method,
                          selected: selected,
                          ink: selected ? theme.cream : theme.ink,
                          deepGreen: selected ? theme.cream : theme.deepGreen,
                          terracotta: theme.terracotta,
                          leafGreen: theme.leafGreen,
                          sprout: theme.sproutGreen,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: AddPlantMetrics.placeCultivationIconLabelGap,
                    ),
                    Text(
                      label.toUpperCase(),
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: theme.body.copyWith(
                        color: selected ? theme.cream : theme.ink,
                        fontSize: AddPlantMetrics.placeCultivationLabelFontSize,
                        letterSpacing:
                            AddPlantMetrics.placeCultivationLabelLetterSpacing,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CultivationCardPainter extends CustomPainter {
  const _CultivationCardPainter({
    required this.selected,
    required this.paper,
    required this.ink,
    required this.deepGreen,
    required this.sprout,
  });

  final bool selected;
  final Color paper;
  final Color ink;
  final Color deepGreen;
  final Color sprout;

  @override
  void paint(Canvas canvas, Size size) {
    final body = Path()
      ..moveTo(1, 2)
      ..lineTo(size.width * 0.24, 1)
      ..lineTo(size.width * 0.49, 3)
      ..lineTo(size.width * 0.75, 1)
      ..lineTo(size.width - 1, 2)
      ..lineTo(size.width - 2, size.height - 2)
      ..lineTo(size.width * 0.74, size.height - 1)
      ..lineTo(size.width * 0.5, size.height - 3)
      ..lineTo(size.width * 0.25, size.height - 1)
      ..lineTo(2, size.height - 2)
      ..close();
    final fill = selected ? deepGreen : paper;
    final border = selected ? ink : deepGreen;
    canvas.drawPath(body, Paint()..color = fill);
    final borderPaint = Paint()
      ..color = border
      ..strokeWidth = AddPlantMetrics.placeCultivationCardBorderWidth
      ..strokeCap = StrokeCap.square
      ..style = PaintingStyle.stroke;
    if (selected) {
      canvas.drawPath(body, borderPaint);
    } else {
      for (final metric in body.computeMetrics()) {
        for (
          var start = 0.0;
          start < metric.length;
          start +=
              AddPlantMetrics.placeCultivationCardDashLength +
              AddPlantMetrics.placeCultivationCardDashGap
        ) {
          final end = math.min(
            start + AddPlantMetrics.placeCultivationCardDashLength,
            metric.length,
          );
          canvas.drawPath(metric.extractPath(start, end), borderPaint);
        }
      }
    }
    if (selected) _paintCheckBadge(canvas, size);
  }

  void _paintCheckBadge(Canvas canvas, Size size) {
    const badgeSize = AddPlantMetrics.placeCultivationCardBadgeSize;
    const radius = badgeSize / 2;
    final center = Offset(
      size.width - AddPlantMetrics.placeCultivationCardBadgeInset - radius,
      AddPlantMetrics.placeCultivationCardBadgeInset + radius,
    );
    canvas
      ..drawCircle(center, radius, Paint()..color = sprout)
      ..drawCircle(
        center,
        radius,
        Paint()
          ..color = deepGreen
          ..strokeWidth = AddPlantMetrics.placeRoomSelectionBadgeBorderWidth
          ..style = PaintingStyle.stroke,
      );
    final check = Path()
      ..moveTo(center.dx - radius * 0.36, center.dy)
      ..lineTo(center.dx - radius * 0.08, center.dy + radius * 0.25)
      ..lineTo(center.dx + radius * 0.4, center.dy - radius * 0.3);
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
  bool shouldRepaint(_CultivationCardPainter oldDelegate) =>
      selected != oldDelegate.selected ||
      paper != oldDelegate.paper ||
      ink != oldDelegate.ink ||
      deepGreen != oldDelegate.deepGreen ||
      sprout != oldDelegate.sprout;
}

class _CultivationIconPainter extends CustomPainter {
  const _CultivationIconPainter({
    required this.method,
    required this.selected,
    required this.ink,
    required this.deepGreen,
    required this.terracotta,
    required this.leafGreen,
    required this.sprout,
  });

  final CultivationMethod method;
  final bool selected;
  final Color ink;
  final Color deepGreen;
  final Color terracotta;
  final Color leafGreen;
  final Color sprout;

  @override
  void paint(Canvas canvas, Size size) {
    if (method == CultivationMethod.soil) {
      _paintPottedPlant(canvas, size);
    } else {
      _paintWaterGlass(canvas, size);
    }
  }

  void _paintPottedPlant(Canvas canvas, Size size) {
    final stemPaint = Paint()
      ..color = selected ? sprout : leafGreen
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(size.width / 2, size.height * 0.69),
      Offset(size.width / 2, size.height * 0.25),
      stemPaint,
    );
    final leftLeaf = Path()
      ..moveTo(size.width / 2, size.height * 0.44)
      ..quadraticBezierTo(
        size.width * 0.12,
        size.height * 0.42,
        size.width * 0.28,
        size.height * 0.16,
      )
      ..quadraticBezierTo(
        size.width * 0.51,
        size.height * 0.2,
        size.width / 2,
        size.height * 0.44,
      )
      ..close();
    final rightLeaf = Path()
      ..moveTo(size.width / 2, size.height * 0.35)
      ..quadraticBezierTo(
        size.width * 0.86,
        size.height * 0.3,
        size.width * 0.72,
        size.height * 0.08,
      )
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.13,
        size.width / 2,
        size.height * 0.35,
      )
      ..close();
    canvas
      ..drawPath(leftLeaf, Paint()..color = leafGreen)
      ..drawPath(rightLeaf, Paint()..color = sprout);
    final pot = Path()
      ..moveTo(size.width * 0.2, size.height * 0.68)
      ..lineTo(size.width * 0.8, size.height * 0.68)
      ..lineTo(size.width * 0.72, size.height * 0.98)
      ..lineTo(size.width * 0.28, size.height * 0.98)
      ..close();
    canvas
      ..drawPath(pot, Paint()..color = terracotta)
      ..drawPath(
        pot,
        Paint()
          ..color = selected ? ink : deepGreen
          ..strokeWidth = 1.2
          ..style = PaintingStyle.stroke,
      );
  }

  void _paintWaterGlass(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = selected ? ink : deepGreen
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    final glass = Path()
      ..moveTo(size.width * 0.27, size.height * 0.28)
      ..lineTo(size.width * 0.73, size.height * 0.28)
      ..lineTo(size.width * 0.69, size.height * 0.96)
      ..quadraticBezierTo(
        size.width / 2,
        size.height,
        size.width * 0.31,
        size.height * 0.96,
      )
      ..close();
    canvas.drawPath(glass, stroke);
    final stemPaint = Paint()
      ..color = selected ? sprout : leafGreen
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(size.width / 2, size.height * 0.48),
      Offset(size.width / 2, size.height * 0.08),
      stemPaint,
    );
    final leaf = Path()
      ..moveTo(size.width / 2, size.height * 0.26)
      ..quadraticBezierTo(
        size.width * 0.17,
        size.height * 0.21,
        size.width * 0.27,
        size.height * 0.02,
      )
      ..quadraticBezierTo(
        size.width * 0.49,
        size.height * 0.05,
        size.width / 2,
        size.height * 0.26,
      )
      ..close();
    canvas.drawPath(leaf, Paint()..color = leafGreen);
    for (final factor in const [0.36, 0.5, 0.64]) {
      canvas.drawLine(
        Offset(size.width / 2, size.height * 0.49),
        Offset(size.width * factor, size.height * 0.82),
        stemPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_CultivationIconPainter oldDelegate) =>
      method != oldDelegate.method ||
      selected != oldDelegate.selected ||
      ink != oldDelegate.ink ||
      deepGreen != oldDelegate.deepGreen ||
      terracotta != oldDelegate.terracotta ||
      leafGreen != oldDelegate.leafGreen ||
      sprout != oldDelegate.sprout;
}
