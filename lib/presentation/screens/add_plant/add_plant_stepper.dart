import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';

class AddPlantStepper extends StatelessWidget {
  const AddPlantStepper({
    required this.currentStep,
    required this.labels,
    required this.semanticsLabels,
    super.key,
  }) : assert(labels.length == 3, 'The stepper displays exactly three steps.'),
       assert(
         semanticsLabels.length == 3,
         'Provide one semantic label for each step.',
       ),
       assert(currentStep >= 0 && currentStep < 3, 'Invalid current step.');

  final int currentStep;
  final List<String> labels;
  final List<String> semanticsLabels;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;

    return ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: AddPlantMetrics.stepperMinimumHeight,
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: AddPlantMetrics.stepperNodeDiameter / 2,
            left: 0,
            right: 0,
            height: AddPlantMetrics.stepperLineWidth,
            child: CustomPaint(
              painter: _StepperLinePainter(color: theme.deepGreen),
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) => Row(
              children: [
                for (var index = 0; index < labels.length; index++)
                  Expanded(
                    child: Transform.translate(
                      offset: Offset(
                        (index - 1) *
                            constraints.maxWidth *
                            AddPlantMetrics.stepperNodeShiftFraction,
                        0,
                      ),
                      child: Semantics(
                        container: true,
                        label: semanticsLabels[index],
                        selected: index == currentStep,
                        child: ExcludeSemantics(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _StepperNode(
                                status: index < currentStep
                                    ? _StepperNodeStatus.complete
                                    : index == currentStep
                                    ? _StepperNodeStatus.current
                                    : _StepperNodeStatus.upcoming,
                              ),
                              const SizedBox(
                                height: AddPlantMetrics.stepperLabelSpacing,
                              ),
                              Text(
                                labels[index].toUpperCase(),
                                textAlign: TextAlign.center,
                                style: theme.label.copyWith(
                                  color: index == currentStep
                                      ? theme.deepGreen
                                      : theme.softInk,
                                  decoration: index == currentStep
                                      ? TextDecoration.underline
                                      : TextDecoration.none,
                                  decorationColor: theme.terracotta,
                                  decorationThickness: AddPlantMetrics
                                      .speciesStepperUnderlineWidth,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _StepperNodeStatus { current, complete, upcoming }

class _StepperNode extends StatelessWidget {
  const _StepperNode({required this.status});

  final _StepperNodeStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final isCurrent = status == _StepperNodeStatus.current;
    final isComplete = status == _StepperNodeStatus.complete;

    return CustomPaint(
      painter: _StepperNodePainter(
        status: status,
        ink: theme.ink,
        terracotta: theme.terracotta,
        sprout: theme.sproutGreen,
        paper: theme.paper,
        dashLength: AddPlantMetrics.stepperLineDashLength,
        dashGap: AddPlantMetrics.stepperLineDashGap,
      ),
      child: SizedBox.square(
        dimension: AddPlantMetrics.stepperNodeDiameter,
        child: isComplete
            ? ExcludeSemantics(
                child: Icon(
                  Icons.check,
                  size: AddPlantMetrics.stepperNodeDiameter * 0.7,
                  color: theme.ink,
                ),
              )
            : isCurrent
            ? Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.ink,
                    shape: BoxShape.circle,
                  ),
                  child: const SizedBox.square(
                    dimension: AddPlantMetrics.stepperCurrentDotDiameter,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}

class _StepperNodePainter extends CustomPainter {
  const _StepperNodePainter({
    required this.status,
    required this.ink,
    required this.terracotta,
    required this.sprout,
    required this.paper,
    required this.dashLength,
    required this.dashGap,
  });

  final _StepperNodeStatus status;
  final Color ink;
  final Color terracotta;
  final Color sprout;
  final Color paper;
  final double dashLength;
  final double dashGap;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final circle = bounds.deflate(AddPlantMetrics.stepperLineWidth / 2);
    final fill = switch (status) {
      _StepperNodeStatus.current => terracotta,
      _StepperNodeStatus.complete => sprout,
      _StepperNodeStatus.upcoming => paper,
    };
    final fillPaint = Paint()..color = fill;
    final outlinePaint = Paint()
      ..color = ink
      ..strokeWidth = AddPlantMetrics.stepperLineWidth
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(circle.center, circle.width / 2, fillPaint);
    if (status == _StepperNodeStatus.upcoming) {
      final path = Path()..addOval(circle);
      for (final metric in path.computeMetrics()) {
        for (
          var start = 0.0;
          start < metric.length;
          start += dashLength + dashGap
        ) {
          final end = math.min(start + dashLength, metric.length);
          canvas.drawPath(metric.extractPath(start, end), outlinePaint);
        }
      }
    } else {
      canvas.drawCircle(circle.center, circle.width / 2, outlinePaint);
    }
  }

  @override
  bool shouldRepaint(_StepperNodePainter oldDelegate) =>
      status != oldDelegate.status ||
      ink != oldDelegate.ink ||
      terracotta != oldDelegate.terracotta ||
      sprout != oldDelegate.sprout ||
      paper != oldDelegate.paper ||
      dashLength != oldDelegate.dashLength ||
      dashGap != oldDelegate.dashGap;
}

class _StepperLinePainter extends CustomPainter {
  const _StepperLinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = AddPlantMetrics.stepperLineWidth;
    for (
      var start = 0.0;
      start < size.width;
      start +=
          AddPlantMetrics.stepperLineDashLength +
          AddPlantMetrics.stepperLineDashGap
    ) {
      final end = math.min(
        start + AddPlantMetrics.stepperLineDashLength,
        size.width,
      );
      canvas.drawLine(Offset(start, 0), Offset(end, 0), paint);
    }
  }

  @override
  bool shouldRepaint(_StepperLinePainter oldDelegate) =>
      color != oldDelegate.color;
}
