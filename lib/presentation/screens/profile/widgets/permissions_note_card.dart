import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/widgets/permission_status_disc.dart';
import 'package:piantala/presentation/screens/profile/widgets/sketch_paper_painter.dart';

/// Nota «Permessi» con lo stato riassunto; il tocco apre i dettagli.
class PermissionsNoteCard extends StatelessWidget {
  const PermissionsNoteCard({
    required this.notificationsGranted,
    required this.cameraGranted,
    required this.onTap,
    super.key,
  });

  final bool notificationsGranted;
  final bool cameraGranted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      button: true,
      label: l10n.profilePermissionsTitle,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: ProfileMetrics.permissionsWidth,
          height: ProfileMetrics.permissionsHeight,
          child: CustomPaint(
            painter: SketchPaperBorderPainter(
              fillColor: theme.cream,
              inkColor: theme.ink,
              seed: 7,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                ProfileMetrics.permissionsPaddingLeft,
                ProfileMetrics.permissionsPaddingTop,
                ProfileMetrics.permissionsPaddingRight,
                ProfileMetrics.permissionsPaddingBottom,
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.topLeft,
                child: SizedBox(
                  width: ProfileMetrics.permissionsWidth -
                      ProfileMetrics.permissionsPaddingLeft -
                      ProfileMetrics.permissionsPaddingRight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.profilePermissionsTitle,
                              style: theme.h1.copyWith(
                                fontSize:
                                    ProfileMetrics.permissionsTitleFontSize,
                                color: theme.ink,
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
                      const SizedBox(
                        height: ProfileMetrics.permissionsTitleRowGap,
                      ),
                      _SummaryRow(
                        active: notificationsGranted,
                        name: l10n.profilePermissionNotificationsName,
                        status: notificationsGranted
                            ? l10n.profilePermissionNotificationsActive
                            : l10n.profilePermissionNotificationsInactive,
                      ),
                      const SizedBox(
                        height: ProfileMetrics.permissionsRowSpacing,
                      ),
                      _SummaryRow(
                        active: cameraGranted,
                        name: l10n.profilePermissionCameraName,
                        status: cameraGranted
                            ? l10n.profilePermissionCameraGranted
                            : l10n.profilePermissionCameraNotAsked,
                      ),
                      const SizedBox(
                        height: ProfileMetrics.permissionsRowSpacing,
                      ),
                      _SummaryRow(
                        active: false,
                        name: l10n.profilePermissionLocationName,
                        status: l10n.profilePermissionLocationUnused,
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

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.active,
    required this.name,
    required this.status,
  });

  final bool active;
  final String name;
  final String status;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PermissionStatusDisc(active: active),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: theme.body.copyWith(
                  fontSize: ProfileMetrics.permissionsLabelFontSize,
                  color: theme.ink,
                ),
              ),
              Text(
                status,
                style: theme.label.copyWith(
                  fontSize: ProfileMetrics.permissionsStatusFontSize,
                  color: theme.softInk,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
