import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';

class PaperPostIt extends StatelessWidget {
  const PaperPostIt({
    required this.title,
    required this.dateText,
    required this.width,
    required this.height,
    this.rotationDegrees = 0,
    this.pinRadius = 6,
    super.key,
  });

  final String title;
  final String dateText;
  final double width;
  final double height;
  final double rotationDegrees;
  final double pinRadius;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final radians = rotationDegrees * 3.141592653589793 / 180;

    return Transform.rotate(
      angle: radians,
      child: Semantics(
        label: '$title $dateText',
        child: SizedBox(
          width: width,
          height: height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _PaperPostItPainter(
                    fillColor: theme.postIt,
                    inkColor: theme.ink,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 16, 8, 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: theme.h2.copyWith(
                        fontSize: 15,
                        color: theme.deepGreen,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      dateText,
                      textAlign: TextAlign.center,
                      style: theme.h2.copyWith(
                        fontSize: 15,
                        color: theme.softInk,
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: (width - pinRadius * 2) / 2,
                top: -pinRadius,
                child: Container(
                  width: pinRadius * 2,
                  height: pinRadius * 2,
                  decoration: BoxDecoration(
                    color: theme.terracotta,
                    shape: BoxShape.circle,
                    border: Border.all(color: theme.ink, width: 1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaperPostItPainter extends CustomPainter {
  const _PaperPostItPainter({required this.fillColor, required this.inkColor});

  final Color fillColor;
  final Color inkColor;

  @override
  void paint(Canvas canvas, Size size) {
    const fold = 18.0;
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

    canvas
      ..drawShadow(body, inkColor.withValues(alpha: 0.18), 3, false)
      ..drawPath(body, Paint()..color = fillColor)
      ..drawPath(
        body,
        Paint()
          ..color = inkColor.withValues(alpha: 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      )
      ..drawPath(foldPath, Paint()..color = inkColor.withValues(alpha: 0.12))
      ..drawPath(
        foldPath,
        Paint()
          ..color = inkColor.withValues(alpha: 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
  }

  @override
  bool shouldRepaint(_PaperPostItPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor || inkColor != oldDelegate.inkColor;
}
