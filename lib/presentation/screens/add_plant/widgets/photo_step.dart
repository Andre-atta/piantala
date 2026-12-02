import 'dart:io';
import 'dart:math' as math;

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';
import 'package:piantala/presentation/screens/add_plant/widgets/inline_paper_note.dart';
import 'package:piantala/presentation/widgets/common/grid_photo_backdrop.dart';
import 'package:piantala/presentation/widgets/common/icon_pill_button.dart';

/// Passo 3 di Aggiungi pianta: scelta della foto dalla galleria o fotocamera.
class PhotoStep extends StatelessWidget {
  const PhotoStep({
    required this.plantName,
    required this.selectedImage,
    required this.error,
    required this.onPickImage,
    super.key,
  });

  final String plantName;
  final File? selectedImage;
  final String? error;
  final ValueChanged<ImageSource> onPickImage;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;

    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        width: AddPlantMetrics.photoContentWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Transform.rotate(
              angle: AddPlantMetrics.photoTitleRotationDegrees * math.pi / 180,
              alignment: Alignment.centerLeft,
              child: Text(
                l10n.addPlantPhotoTitle(plantName),
                key: const ValueKey('add-plant-photo-title'),
                softWrap: true,
                maxLines: null,
                overflow: TextOverflow.visible,
                style: theme.h2.copyWith(
                  color: theme.deepGreen,
                  fontSize: AddPlantMetrics.photoTitleFontSize,
                  height: AddPlantMetrics.photoTitleLineHeight,
                ),
              ),
            ),
            const SizedBox(height: AddPlantMetrics.photoTitleToFrameGap),
            SizedBox(
              width: AddPlantMetrics.photoFrameWidth,
              height: AddPlantMetrics.photoFrameHeight,
              child: GridPhotoBackdrop(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (selectedImage case final image?)
                      Image.file(
                        image,
                        key: const ValueKey('add-plant-photo-preview'),
                        fit: BoxFit.cover,
                      )
                    else
                      Center(
                        child: DecoratedBox(
                          decoration: const BoxDecoration(
                            color: AddPlantMetrics.photoEmptyLabelColor,
                          ),
                          child: Padding(
                            padding: AddPlantMetrics.photoEmptyLabelPadding,
                            child: Text(
                              l10n.addPlantPhotoEmpty,
                              key: const ValueKey('add-plant-photo-empty'),
                              textAlign: TextAlign.center,
                              style: theme.body.copyWith(color: theme.softInk),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AddPlantMetrics.photoActionsTopGap),
            Row(
              children: [
                const SizedBox(width: AddPlantMetrics.photoActionsLeft),
                SizedBox(
                  width: AddPlantMetrics.photoActionWidth,
                  child: IconPillButton(
                    key: const ValueKey('add-plant-photo-gallery'),
                    label: l10n.addPlantPhotoGallery,
                    semanticLabel: l10n.addPlantPhotoGallerySemantics,
                    icon: Icons.photo_library_outlined,
                    onPressed: () => onPickImage(ImageSource.gallery),
                  ),
                ),
                const SizedBox(width: AddPlantMetrics.photoActionGap),
                Padding(
                  padding: const EdgeInsets.only(
                    top: AddPlantMetrics.photoCameraVerticalOffset,
                  ),
                  child: SizedBox(
                    width: AddPlantMetrics.photoActionWidth,
                    child: IconPillButton(
                      key: const ValueKey('add-plant-photo-camera'),
                      label: l10n.addPlantPhotoCamera,
                      semanticLabel: l10n.addPlantPhotoCameraSemantics,
                      icon: Icons.photo_camera_outlined,
                      onPressed: () => onPickImage(ImageSource.camera),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AddPlantMetrics.photoGuidanceTopGap),
            Text(
              l10n.addPlantPhotoGuidance,
              key: const ValueKey('add-plant-photo-guidance'),
              softWrap: true,
              maxLines: null,
              overflow: TextOverflow.visible,
              textAlign: TextAlign.center,
              style: theme.body.copyWith(
                color: theme.softInk,
                fontSize: AddPlantMetrics.photoGuidanceFontSize,
                height: AddPlantMetrics.photoGuidanceLineHeight,
              ),
            ),
            if (error case final message?) ...[
              const SizedBox(height: AppSpacing.sm),
              InlinePaperNote(
                key: const ValueKey('add-plant-photo-error'),
                text: message,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
