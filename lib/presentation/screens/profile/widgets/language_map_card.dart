import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';
import 'package:piantala/presentation/screens/profile/widgets/world_map_painter.dart';

/// Mappa con il cartellino della lingua attuale; il tocco apre la scelta.
class LanguageMapCard extends StatelessWidget {
  const LanguageMapCard({
    required this.languageLabel,
    required this.onTap,
    super.key,
  });

  final String languageLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;

    return Semantics(
      button: true,
      label: languageLabel,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: ProfileMetrics.mapWidth,
          height: ProfileMetrics.mapHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: WorldMapPainter(
                      inkColor: theme.ink,
                      outlineColor: theme.deepGreen,
                      accentColor: theme.terracotta,
                      leftPinColor: theme.terracotta,
                      rightPinColor: theme.deepGreen,
                      highlightColor: theme.cream,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: ProfileMetrics.mapPillDotLeft,
                top: ProfileMetrics.mapPillDotTop,
                child: Container(
                  width: ProfileMetrics.mapPillDotSize,
                  height: ProfileMetrics.mapPillDotSize,
                  decoration: BoxDecoration(
                    color: theme.terracotta,
                    shape: BoxShape.circle,
                    border: Border.all(color: theme.ink, width: 1.5),
                  ),
                ),
              ),
              Positioned(
                left: ProfileMetrics.mapPillLeft,
                top: ProfileMetrics.mapPillTop,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ProfileMetrics.mapPillHorizontalPadding,
                    vertical: ProfileMetrics.mapPillVerticalPadding,
                  ),
                  decoration: BoxDecoration(
                    color: theme.cream,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(color: theme.ink, width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: ProfilePalette.shadowInk.withValues(alpha: 0.2),
                        offset: const Offset(2, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        languageLabel,
                        style: theme.body.copyWith(
                          fontSize: ProfileMetrics.mapPillFontSize,
                          color: theme.ink,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: ProfileMetrics.chevronSize,
                        color: theme.ink,
                      ),
                    ],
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
