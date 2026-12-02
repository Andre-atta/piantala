import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';
import 'package:piantala/presentation/widgets/common/paper_depth.dart';
import 'package:piantala/presentation/widgets/common/paper_tape.dart';

/// Foglio di carta irregolare con nastro adesivo e footer opzionale appeso.
class SpeciesPaperSheet extends StatelessWidget {
  const SpeciesPaperSheet({required this.child, this.footer, super.key});

  final Widget child;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final footerReserve = footer == null
        ? 0.0
        : AddPlantMetrics.speciesSheetFooterReserve;
    return Transform.rotate(
      angle: AddPlantMetrics.addPlantSheetRotationDegrees * math.pi / 180,
      child: CustomPaint(
        painter: _SpeciesPaperPainter(
          fillColor: theme.paper,
          inkColor: theme.ink,
          sproutColor: theme.sproutGreen,
          bodyBottomInset: footerReserve,
        ),
        child: Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              bottom: footerReserve,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.sm + AddPlantMetrics.speciesSheetTapeHeight / 2,
                  AppSpacing.md,
                  AppSpacing.sm + 9,
                ),
                child: child,
              ),
            ),
            if (footer != null)
              Positioned(
                left: AppSpacing.lg,
                right: AppSpacing.lg,
                bottom: AddPlantMetrics.speciesTagOverlapBelowSheet,
                child: Transform.rotate(
                  angle:
                      -AddPlantMetrics.addPlantSheetRotationDegrees *
                      math.pi /
                      180,
                  child: footer,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SpeciesPaperPainter extends CustomPainter {
  const _SpeciesPaperPainter({
    required this.fillColor,
    required this.inkColor,
    required this.sproutColor,
    required this.bodyBottomInset,
  });

  final Color fillColor;
  final Color inkColor;
  final Color sproutColor;
  final double bodyBottomInset;

  @override
  void paint(Canvas canvas, Size size) {
    final body = irregularRectPath(
      Rect.fromLTRB(
        0,
        AddPlantMetrics.speciesSheetTapeHeight / 2,
        size.width,
        size.height - bodyBottomInset,
      ),
      seed: AddPlantMetrics.addPlantSheetSeed,
    );
    paintPaperDepth(
      canvas,
      body,
      layers: AddPlantMetrics.speciesPaperShadowLayers,
    );
    canvas
      ..drawPath(body, Paint()..color = fillColor)
      ..drawPath(
        body,
        Paint()
          ..color = inkColor
          ..strokeWidth = AddPlantMetrics.speciesSheetBorderWidth
          ..style = PaintingStyle.stroke,
      );
    paintPaperTape(
      canvas: canvas,
      center: const Offset(
        AddPlantMetrics.speciesSheetTapeLeft +
            AddPlantMetrics.speciesSheetTapeWidth / 2,
        AddPlantMetrics.speciesSheetTapeHeight / 2,
      ),
      width: AddPlantMetrics.speciesSheetTapeWidth,
      height: AddPlantMetrics.speciesSheetTapeHeight,
      fillColor: sproutColor,
      borderColor: inkColor,
      fillOpacity: AddPlantMetrics.speciesTapeFillOpacity,
      borderOpacity: AddPlantMetrics.speciesTapeBorderOpacity,
      strokeWidth: AddPlantMetrics.speciesSheetBorderWidth,
      serrated: true,
    );
  }

  @override
  bool shouldRepaint(_SpeciesPaperPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor ||
      inkColor != oldDelegate.inkColor ||
      sproutColor != oldDelegate.sproutColor ||
      bodyBottomInset != oldDelegate.bodyBottomInset;
}
