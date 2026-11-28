import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/widgets/sketch_paper_painter.dart';

/// Striscia «Account»: apre il foglio con uscita ed eliminazione.
class AccountStrip extends StatelessWidget {
  const AccountStrip({
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;

    return Semantics(
      button: true,
      label: '$title. $subtitle',
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: ProfileMetrics.accountWidth,
          height: ProfileMetrics.accountHeight,
          child: CustomPaint(
            painter: SketchPaperBorderPainter(
              fillColor: theme.paper,
              inkColor: theme.ink,
              seed: 9,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: ProfileMetrics.accountPaddingH,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: theme.label.copyWith(
                              fontSize: ProfileMetrics.accountTitleFontSize,
                              color: theme.softInk,
                            ),
                          ),
                          Text(
                            subtitle,
                            style: theme.body.copyWith(
                              fontSize: ProfileMetrics.accountSubtitleFontSize,
                              color: theme.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    size: ProfileMetrics.chevronSize,
                    color: theme.ink,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
