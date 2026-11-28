import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';
import 'package:piantala/presentation/screens/profile/widgets/sketch_paper_painter.dart';

/// Polaroid con la foto profilo (riquadro) e il nome. Dimensione fissa del
/// design: la posiziona e la ruota `ProfileBoard`.
class ProfilePolaroid extends StatelessWidget {
  const ProfilePolaroid({
    required this.photoUrl,
    required this.defaultAvatarAsset,
    required this.displayName,
    required this.isLoading,
    required this.onPhotoTap,
    required this.onNameTap,
    super.key,
  });

  final String? photoUrl;
  final String defaultAvatarAsset;
  final String displayName;
  final bool isLoading;
  final VoidCallback onPhotoTap;
  final VoidCallback onNameTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final cacheWidth = (ProfileMetrics.polaroidPhotoWidth *
            MediaQuery.devicePixelRatioOf(context))
        .round();

    final fallback = Image.asset(
      defaultAvatarAsset,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      cacheWidth: cacheWidth,
      errorBuilder: (_, __, ___) => ColoredBox(
        color: theme.paperTan,
        child: Icon(Icons.eco, color: theme.deepGreen),
      ),
    );

    final url = photoUrl;
    final Widget photo;
    if (isLoading) {
      photo = Center(
        child: CircularProgressIndicator(color: theme.deepGreen),
      );
    } else if (url != null && url.isNotEmpty) {
      photo = Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, __, ___) => fallback,
      );
    } else {
      photo = fallback;
    }

    return SizedBox(
      width: ProfileMetrics.polaroidWidth,
      height: ProfileMetrics.polaroidHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: SketchPaperBorderPainter(
                fillColor: theme.cream,
                inkColor: theme.ink,
                seed: 3,
              ),
            ),
          ),
          Positioned(
            left: ProfileMetrics.polaroidPhotoLeft,
            top: ProfileMetrics.polaroidPhotoTop,
            width: ProfileMetrics.polaroidPhotoWidth,
            height: ProfileMetrics.polaroidPhotoHeight,
            child: Semantics(
              button: true,
              label: displayName,
              child: GestureDetector(
                onTap: onPhotoTap,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        ProfilePalette.photoTop,
                        ProfilePalette.photoBottom,
                      ],
                    ),
                    border: Border.all(
                      color: theme.deepGreen.withValues(alpha: 0.25),
                      width: 0.8,
                    ),
                  ),
                  child: ClipRect(child: photo),
                ),
              ),
            ),
          ),
          Positioned(
            left: ProfileMetrics.polaroidPhotoLeft,
            top: ProfileMetrics.polaroidNameTop,
            width: ProfileMetrics.polaroidPhotoWidth,
            height: ProfileMetrics.polaroidNameHeight,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onNameTap,
              child: Center(
                child: Text(
                  displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: theme.h1.copyWith(
                    fontSize: ProfileMetrics.polaroidNameFontSize,
                    color: theme.ink,
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            top: -ProfileMetrics.tapeTopOffset,
            left: (ProfileMetrics.polaroidWidth - ProfileMetrics.tapeWidth) / 2,
            child: _Tape(),
          ),
        ],
      ),
    );
  }
}

class _Tape extends StatelessWidget {
  const _Tape();

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: ProfileMetrics.tapeRotation * ProfileMetrics.degreesToRadians,
      child: Container(
        width: ProfileMetrics.tapeWidth,
        height: ProfileMetrics.tapeHeight,
        decoration: BoxDecoration(
          color: ProfilePalette.tape.withValues(alpha: 0.82),
          border: Border.all(
            color: ProfilePalette.tapeEdge.withValues(alpha: 0.7),
            width: 0.8,
          ),
          boxShadow: [
            BoxShadow(
              color: ProfilePalette.shadowInk.withValues(alpha: 0.18),
              offset: const Offset(1, 2),
              blurRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (var i = 0; i < 2; i++)
              Container(
                height: 1,
                color: ProfilePalette.tapeShine,
              ),
          ],
        ),
      ),
    );
  }
}
