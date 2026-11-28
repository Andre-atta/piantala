import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/widgets/account_strip.dart';
import 'package:piantala/presentation/screens/profile/widgets/corkboard_frame_painter.dart';
import 'package:piantala/presentation/screens/profile/widgets/corkboard_surface_painter.dart';
import 'package:piantala/presentation/screens/profile/widgets/corkboard_wire_painter.dart';
import 'package:piantala/presentation/screens/profile/widgets/language_map_card.dart';
import 'package:piantala/presentation/screens/profile/widgets/permissions_note_card.dart';
import 'package:piantala/presentation/screens/profile/widgets/profile_polaroid.dart';
import 'package:piantala/presentation/screens/profile/widgets/reminder_post_it.dart';
import 'package:piantala/presentation/screens/profile/widgets/version_hanging_tag.dart';

/// La Bacheca: filo, cornice, sughero e gli oggetti appuntati.
/// Si disegna in larghezza 390 e altezza variabile (700-780, secondo lo
/// schermo); le righe di oggetti si distribuiscono sullo spazio. Niente scroll.
class ProfileBoard extends StatelessWidget {
  const ProfileBoard({
    required this.displayName,
    required this.photoUrl,
    required this.defaultAvatarAsset,
    required this.isUploadingAvatar,
    required this.reminderText,
    required this.languageLabel,
    required this.notificationsGranted,
    required this.cameraGranted,
    required this.onPhotoTap,
    required this.onNameTap,
    required this.onReminderTap,
    required this.onLanguageTap,
    required this.onPermissionsTap,
    required this.onAccountTap,
    super.key,
  });

  final String displayName;
  final String? photoUrl;
  final String defaultAvatarAsset;
  final bool isUploadingAvatar;
  final String reminderText;
  final String languageLabel;
  final bool notificationsGranted;
  final bool cameraGranted;
  final VoidCallback onPhotoTap;
  final VoidCallback onNameTap;
  final VoidCallback onReminderTap;
  final VoidCallback onLanguageTap;
  final VoidCallback onPermissionsTap;
  final VoidCallback onAccountTap;

  Widget _placed({
    required double left,
    required double top,
    required double width,
    required double height,
    required double rotation,
    required Widget child,
  }) {
    return Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: Transform.rotate(
        angle: rotation * ProfileMetrics.degreesToRadians,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final boardHeight = (constraints.maxHeight *
                ProfileMetrics.boardWidth /
                constraints.maxWidth)
            .clamp(ProfileMetrics.minBoardHeight, ProfileMetrics.maxBoardHeight)
            .toDouble();
        final y = _RowTops.compute(boardHeight);
        return SizedBox(
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          child: FittedBox(
            alignment: Alignment.topCenter,
            child: MediaQuery.withClampedTextScaling(
              minScaleFactor: 1,
              maxScaleFactor: ProfileMetrics.maxTextScale,
              child: SizedBox(
                width: ProfileMetrics.boardWidth,
                height: boardHeight,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: ProfileMetrics.frameLeft,
                      top: ProfileMetrics.frameTop,
                      width: ProfileMetrics.frameWidth,
                      height: y.frameHeight,
                      child: RepaintBoundary(
                        child: CustomPaint(
                          painter: CorkboardFramePainter(inkColor: theme.ink),
                        ),
                      ),
                    ),
                    Positioned(
                      left: ProfileMetrics.corkLeft,
                      top: ProfileMetrics.corkTop,
                      width: ProfileMetrics.corkWidth,
                      height: y.corkHeight,
                      child: const RepaintBoundary(
                        child: CustomPaint(
                          painter: CorkboardSurfacePainter(),
                        ),
                      ),
                    ),
                    const Positioned.fill(
                      child: CustomPaint(painter: CorkboardWirePainter()),
                    ),
                    _placed(
                      left: ProfileMetrics.polaroidLeft,
                      top: y.polaroid,
                      width: ProfileMetrics.polaroidWidth,
                      height: ProfileMetrics.polaroidHeight,
                      rotation: ProfileMetrics.polaroidRotation,
                      child: ProfilePolaroid(
                        photoUrl: photoUrl,
                        defaultAvatarAsset: defaultAvatarAsset,
                        displayName: displayName,
                        isLoading: isUploadingAvatar,
                        onPhotoTap: onPhotoTap,
                        onNameTap: onNameTap,
                      ),
                    ),
                    _placed(
                      left: ProfileMetrics.postItLeft,
                      top: y.postIt,
                      width: ProfileMetrics.postItSize,
                      height: ProfileMetrics.postItSize,
                      rotation: ProfileMetrics.postItRotation,
                      child: ReminderPostIt(
                        title: l10n.profileReminderPostItTitle,
                        timeText: reminderText,
                        subtitle: l10n.profileReminderEveryMorning,
                        onTap: onReminderTap,
                      ),
                    ),
                    _placed(
                      left: ProfileMetrics.mapLeft,
                      top: y.map,
                      width: ProfileMetrics.mapWidth,
                      height: ProfileMetrics.mapHeight,
                      rotation: ProfileMetrics.mapRotation,
                      child: LanguageMapCard(
                        languageLabel: languageLabel,
                        onTap: onLanguageTap,
                      ),
                    ),
                    _placed(
                      left: ProfileMetrics.permissionsLeft,
                      top: y.permissions,
                      width: ProfileMetrics.permissionsWidth,
                      height: ProfileMetrics.permissionsHeight,
                      rotation: ProfileMetrics.permissionsRotation,
                      child: PermissionsNoteCard(
                        notificationsGranted: notificationsGranted,
                        cameraGranted: cameraGranted,
                        onTap: onPermissionsTap,
                      ),
                    ),
                    _placed(
                      left: ProfileMetrics.versionLeft,
                      top: y.version,
                      width: ProfileMetrics.versionWidth,
                      height: ProfileMetrics.versionHeight,
                      rotation: ProfileMetrics.versionRotation,
                      child: VersionHangingTag(
                        title: l10n.settingsAboutVersion,
                        version: l10n.settingsAboutVersionNumber,
                      ),
                    ),
                    _placed(
                      left: ProfileMetrics.accountLeft,
                      top: y.account,
                      width: ProfileMetrics.accountWidth,
                      height: ProfileMetrics.accountHeight,
                      rotation: ProfileMetrics.accountRotation,
                      child: AccountStrip(
                        title: l10n.profileAccountSectionTitle,
                        subtitle: l10n.profileAccountStripSubtitle,
                        onTap: onAccountTap,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Posizioni verticali (in coordinate di design) per una data altezza.
class _RowTops {
  const _RowTops({
    required this.frameHeight,
    required this.corkHeight,
    required this.polaroid,
    required this.postIt,
    required this.map,
    required this.permissions,
    required this.version,
    required this.account,
  });

  factory _RowTops.compute(double boardHeight) {
    final frameHeight = boardHeight -
        ProfileMetrics.frameTop -
        ProfileMetrics.boardBottomMargin;
    final corkHeight = frameHeight - 2 * ProfileMetrics.frameBevel;
    final start = ProfileMetrics.corkTop + ProfileMetrics.corkContentTopInset;
    final end = ProfileMetrics.corkTop +
        corkHeight +
        ProfileMetrics.accountOverhang;
    const rows = ProfileMetrics.polaroidHeight +
        ProfileMetrics.mapHeight +
        ProfileMetrics.permissionsHeight +
        ProfileMetrics.accountHeight;
    final gap = math.max(
      ProfileMetrics.rowGapMin,
      (end - start - rows) / 3,
    );
    final map = start + ProfileMetrics.polaroidHeight + gap;
    final permissions = map + ProfileMetrics.mapHeight + gap;
    return _RowTops(
      frameHeight: frameHeight,
      corkHeight: corkHeight,
      polaroid: start,
      postIt: start + ProfileMetrics.postItTopOffset,
      map: map,
      permissions: permissions,
      version: permissions + ProfileMetrics.versionTopOffset,
      account: permissions + ProfileMetrics.permissionsHeight + gap,
    );
  }

  final double frameHeight;
  final double corkHeight;
  final double polaroid;
  final double postIt;
  final double map;
  final double permissions;
  final double version;
  final double account;
}
