import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';

class IconPillButton extends StatefulWidget {
  const IconPillButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.semanticLabel,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final String? semanticLabel;

  @override
  State<IconPillButton> createState() => _IconPillButtonState();
}

class _IconPillButtonState extends State<IconPillButton> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (_isPressed != value) setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final enabled = widget.onPressed != null;
    final animationDuration = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : const Duration(
            milliseconds: AddPlantMetrics.iconPillAnimationMilliseconds,
          );
    final painter = _IconPillPainter(
      ink: theme.ink,
      fill: theme.paper,
      shadowOffsets: AddPlantMetrics.iconPillShadowOffsets,
      shadowOpacity: AddPlantMetrics.iconPillShadowOpacity,
    );

    return Semantics(
      button: true,
      label: widget.semanticLabel ?? widget.label,
      enabled: enabled,
      onTap: widget.onPressed,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          onTapDown: enabled ? (_) => _setPressed(true) : null,
          onTapUp: enabled ? (_) => _setPressed(false) : null,
          onTapCancel: enabled ? () => _setPressed(false) : null,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: AddPlantMetrics.iconPillMinimumTarget,
              minHeight: AddPlantMetrics.iconPillMinimumTarget,
            ),
            child: AnimatedContainer(
              duration: animationDuration,
              transform: Matrix4.translationValues(
                0,
                _isPressed ? AddPlantMetrics.iconPillPressedOffset : 0,
                0,
              ),
              child: CustomPaint(
                painter: painter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AddPlantMetrics.iconPillHorizontalPadding,
                    vertical: AddPlantMetrics.iconPillVerticalPadding,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        widget.icon,
                        size: AddPlantMetrics.iconPillIconSize,
                        color: enabled ? theme.ink : theme.softInk,
                      ),
                      const SizedBox(
                        width: AddPlantMetrics.iconPillIconLabelSpacing,
                      ),
                      Flexible(
                        child: Text(
                          widget.label.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: theme.body.copyWith(
                            color: enabled ? theme.ink : theme.softInk,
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

class _IconPillPainter extends CustomPainter {
  const _IconPillPainter({
    required this.ink,
    required this.fill,
    required this.shadowOffsets,
    required this.shadowOpacity,
  });

  final Color ink;
  final Color fill;
  final List<Offset> shadowOffsets;
  final List<double> shadowOpacity;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(
        AddPlantMetrics.iconPillShapePoints.first.dx * size.width,
        AddPlantMetrics.iconPillShapePoints.first.dy * size.height,
      );
    for (final point in AddPlantMetrics.iconPillShapePoints.skip(1)) {
      path.lineTo(point.dx * size.width, point.dy * size.height);
    }
    path.close();

    for (var index = 0; index < shadowOffsets.length; index++) {
      canvas.drawPath(
        path.shift(shadowOffsets[index]),
        Paint()..color = ink.withValues(alpha: shadowOpacity[index]),
      );
    }
    canvas
      ..drawPath(path, Paint()..color = fill)
      ..drawPath(
        path,
        Paint()
          ..color = ink
          ..strokeWidth = AddPlantMetrics.iconPillOutlineWidth
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round,
      );
  }

  @override
  bool shouldRepaint(_IconPillPainter oldDelegate) =>
      ink != oldDelegate.ink ||
      fill != oldDelegate.fill ||
      !identical(shadowOffsets, oldDelegate.shadowOffsets) ||
      !identical(shadowOpacity, oldDelegate.shadowOpacity);
}
