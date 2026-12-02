import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/widgets/common/add_plant_metrics.dart';

/// Passo 3 di Aggiungi pianta: scelta della foto dalla galleria o fotocamera.
class PhotoStep extends StatelessWidget {
  const PhotoStep({
    required this.selectedImage,
    required this.onPickImage,
    super.key,
  });

  final File? selectedImage;
  final ValueChanged<ImageSource> onPickImage;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        if (selectedImage != null)
          Image.file(
            selectedImage!,
            height: AddPlantMetrics.photoGridCellHeight * 10,
            width: double.infinity,
            fit: BoxFit.cover,
          )
        else
          SizedBox(
            height: AddPlantMetrics.photoGridCellHeight * 10,
            width: double.infinity,
            child: Center(
              child: Icon(
                Icons.camera_alt,
                size: AddPlantMetrics.photoGridCellWidth * 3,
                color: theme.softInk,
              ),
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton.icon(
              onPressed: () => onPickImage(ImageSource.gallery),
              icon: const Icon(Icons.photo_library),
              label: Text(l10n.addPlantPhotoGallery),
            ),
            TextButton.icon(
              onPressed: () => onPickImage(ImageSource.camera),
              icon: const Icon(Icons.camera_alt),
              label: Text(l10n.addPlantPhotoCamera),
            ),
          ],
        ),
      ],
    );
  }
}
