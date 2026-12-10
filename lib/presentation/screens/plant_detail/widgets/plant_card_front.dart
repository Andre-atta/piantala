import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/core/utils/plant_asset_resolver.dart';
import 'package:piantala/domain/entities/plant_entity.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/screens/plant_detail/plant_detail_metrics.dart';
import 'package:piantala/presentation/screens/plant_detail/widgets/edit_plant_dialog.dart';
import 'package:piantala/presentation/screens/plant_detail/widgets/fertilizing_action_card.dart';
import 'package:piantala/presentation/screens/plant_detail/widgets/watering_action_card.dart';
import 'package:piantala/presentation/widgets/common/grid_photo_backdrop.dart';
import 'package:piantala/presentation/widgets/common/paper_post_it.dart';
import 'package:piantala/presentation/widgets/common/paper_text_link.dart';
import 'package:piantala/presentation/widgets/common/sketch_paper_painter.dart';

class PlantCardFront extends ConsumerWidget {
  const PlantCardFront({required this.plant, required this.onFlip, super.key});

  final PlantEntity plant;
  final VoidCallback onFlip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;
    final displayName = plant.customName.trim().isNotEmpty
        ? plant.customName
        : (plant.speciesCommonName?.trim().isNotEmpty ?? false)
        ? plant.speciesCommonName!
        : l10n.plantDetailPlantFallback;
    final acquired = plant.acquisitionDate ?? plant.createdAt;
    final wateredAt = plant.wateringConfig?.lastWateredAt;
    final fertilizedAt = plant.fertilizingConfig?.lastFertilizedAt;
    final now = DateTime.now();
    final waterDone =
        wateredAt != null &&
        wateredAt
            .add(
              Duration(
                days:
                    plant.wateringConfig?.frequencyDays ??
                    (plant.cultivationMethod == 'hydro' ? 3 : 7),
              ),
            )
            .isAfter(now);
    final fertilizingDone =
        fertilizedAt != null &&
        fertilizedAt
            .add(
              Duration(
                days:
                    plant.fertilizingConfig?.frequencyDays ??
                    (plant.cultivationMethod == 'hydro' ? 15 : 30),
              ),
            )
            .isAfter(now);

    return SizedBox(
      width: PlantDetailMetrics.cardWidth,
      height: PlantDetailMetrics.cardHeight,
      child: CustomPaint(
        painter: SketchPaperBorderPainter(
          fillColor: theme.paper,
          inkColor: theme.ink,
          seed: 9,
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 6,
              top: 6,
              child: Transform.rotate(
                angle: -4 * math.pi / 180,
                child: IconButton(
                  constraints: const BoxConstraints(
                    minWidth: PlantDetailMetrics.minimumTarget,
                    minHeight: PlantDetailMetrics.minimumTarget,
                  ),
                  tooltip: l10n.plantDetailBack,
                  onPressed: () => context.pop(),
                  icon: Icon(Icons.arrow_back, color: theme.deepGreen),
                ),
              ),
            ),
            Positioned(
              right: 6,
              top: 6,
              child: Transform.rotate(
                angle: 5 * math.pi / 180,
                child: IconButton(
                  constraints: const BoxConstraints(
                    minWidth: PlantDetailMetrics.minimumTarget,
                    minHeight: PlantDetailMetrics.minimumTarget,
                  ),
                  tooltip: l10n.plantDetailEdit,
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (_) => EditPlantDialog(plant: plant),
                    );
                  },
                  icon: Icon(Icons.edit_outlined, color: theme.deepGreen),
                ),
              ),
            ),
            Positioned(
              left:
                  (PlantDetailMetrics.cardWidth -
                      PlantDetailMetrics.titleMaxWidth) /
                  2,
              top: 18,
              width: PlantDetailMetrics.titleMaxWidth,
              height:
                  PlantDetailMetrics.titleFontSize *
                  PlantDetailMetrics.titleLineHeight,
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _capitalizeFirst(displayName),
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    style: theme.display.copyWith(
                      fontSize: PlantDetailMetrics.titleFontSize,
                      height: PlantDetailMetrics.titleLineHeight,
                      color: theme.deepGreen,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left:
                  (PlantDetailMetrics.cardWidth -
                      PlantDetailMetrics.photoFrameWidth) /
                  2,
              top: PlantDetailMetrics.photoFrameTop,
              child: Transform.rotate(
                angle:
                    PlantDetailMetrics.photoFrameRotationDegrees *
                    math.pi /
                    180,
                child: SizedBox(
                  width: PlantDetailMetrics.photoFrameWidth,
                  height: PlantDetailMetrics.photoFrameHeight,
                  child: GridPhotoBackdrop(
                    child: Stack(
                      clipBehavior: Clip.none,
                      fit: StackFit.expand,
                      children: [
                        if (_isSupportedPhoto(plant.photoUrl))
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: FractionallySizedBox(
                              widthFactor: PlantDetailMetrics.photoScale,
                              heightFactor: PlantDetailMetrics.photoScale,
                              child: Transform.rotate(
                                angle:
                                    PlantDetailMetrics.photoRotationDegrees *
                                    math.pi /
                                    180,
                                child: _PlantPhoto(
                                  plant: plant,
                                  source: plant.photoUrl!,
                                ),
                              ),
                            ),
                          )
                        else
                          _SpeciesImage(plant: plant),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: PlantDetailMetrics.postItLeft,
              top: PlantDetailMetrics.postItTop,
              child: PaperPostIt(
                title: l10n.plantDetailWithYouSince,
                dateText: DateFormat.yMMMd(
                  Localizations.localeOf(context).toLanguageTag(),
                ).format(acquired),
                width: PlantDetailMetrics.postItWidth,
                height: PlantDetailMetrics.postItHeight,
                rotationDegrees: PlantDetailMetrics.postItRotationDegrees,
              ),
            ),
            Positioned(
              left: _stampInset(
                PlantDetailMetrics.wateringStampRotationDegrees,
              ),
              top: PlantDetailMetrics.stampTop,
              child: _CareStamp(
                icon: Icons.water_drop,
                label: l10n.plantDetailWatering,
                stateLabel: waterDone
                    ? l10n.plantDetailDone
                    : l10n.plantDetailToDo,
                done: waterDone,
                rotationDegrees:
                    PlantDetailMetrics.wateringStampRotationDegrees,
                semanticsLabel: l10n.plantDetailWatering,
                onPressed: () => waterPlant(context, ref, plant),
              ),
            ),
            Positioned(
              right: _stampInset(
                PlantDetailMetrics.fertilizingStampRotationDegrees,
              ),
              top: PlantDetailMetrics.stampTop,
              child: _CareStamp(
                icon: Icons.compost,
                label: l10n.plantDetailFertilizing,
                stateLabel: fertilizingDone
                    ? l10n.plantDetailDone
                    : l10n.plantDetailToDo,
                done: fertilizingDone,
                rotationDegrees:
                    PlantDetailMetrics.fertilizingStampRotationDegrees,
                semanticsLabel: l10n.plantDetailFertilizing,
                onPressed: () => fertilizePlant(context, ref, plant),
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              top: PlantDetailMetrics.statusTop,
              child: Text(
                '${_daysStatus(wateredAt, l10n.plantDetailNeverWatered, l10n.plantDetailWateredDaysAgo, now)} · ${_daysStatus(fertilizedAt, l10n.plantDetailNeverFertilized, l10n.plantDetailFertilizedDaysAgo, now)}',
                textAlign: TextAlign.center,
                style: theme.body.copyWith(
                  fontSize: PlantDetailMetrics.statusFontSize,
                  height: PlantDetailMetrics.statusLineHeight,
                  color: theme.softInk,
                ),
              ),
            ),
            Positioned(
              left: 26,
              right: 26,
              top: PlantDetailMetrics.adviceTop,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomPaint(
                    painter: _WavyLinePainter(theme.deepGreen),
                    size: const Size(310, 8),
                  ),
                  const SizedBox(height: 6),
                  Transform.rotate(
                    angle:
                        PlantDetailMetrics.adviceTitleRotationDegrees *
                        math.pi /
                        180,
                    child: Text(
                      l10n.plantDetailAdviceTitle,
                      style: theme.h2.copyWith(
                        fontSize: PlantDetailMetrics.adviceTitleFontSize,
                        color: theme.deepGreen,
                        height: PlantDetailMetrics.adviceTitleLineHeight,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.lightbulb_outline,
                        size: 22,
                        color: theme.deepGreen,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          plant.cultivationMethod == 'hydro'
                              ? l10n.plantCardHydroAdvice
                              : l10n.plantDetailGenericAdvice,
                          style: theme.body.copyWith(
                            fontSize: PlantDetailMetrics.adviceTextFontSize,
                            height: PlantDetailMetrics.adviceTextLineHeight,
                            color: theme.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              right: 24,
              bottom: 22,
              child: PaperTextLink(
                label: l10n.plantCardFlipToBack,
                semanticsLabel: l10n.plantCardFlipSemantics,
                onPressed: onFlip,
                trailing: Icon(
                  Icons.arrow_forward,
                  size: AppSizes.iconSm,
                  color: theme.deepGreen,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _capitalizeFirst(String value) {
    if (value.isEmpty) return value;
    return '${value[0].toUpperCase()}${value.substring(1)}';
  }

  double _stampInset(double rotationDegrees) {
    final radians = rotationDegrees.abs() * math.pi / 180;
    final rotatedBounds =
        PlantDetailMetrics.stampSize * (math.cos(radians) + math.sin(radians));
    return PlantDetailMetrics.stampInset +
        (rotatedBounds - PlantDetailMetrics.stampSize) / 2;
  }

  bool _isSupportedPhoto(String? photoUrl) {
    if (photoUrl == null || photoUrl.trim().isEmpty) return false;
    final source = photoUrl.trim();
    if (RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(source)) return true;
    final uri = Uri.tryParse(source);
    if (uri == null) return false;
    if (uri.scheme == 'https') {
      return uri.host == 'firebasestorage.googleapis.com';
    }
    return uri.scheme.isEmpty || uri.scheme == 'file';
  }

  String _daysStatus(
    DateTime? date,
    String neverText,
    String Function(int days) daysText,
    DateTime now,
  ) {
    if (date == null) return neverText;
    final days = math.max(0, now.difference(date).inDays);
    return daysText(days);
  }
}

class _SpeciesImage extends StatelessWidget {
  const _SpeciesImage({required this.plant});

  final PlantEntity plant;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final water = plant.cultivationMethod == 'hydro';
    final asset =
        PlantAssetResolver.plantAsset(
          plant.canonicalSpeciesSlug,
          water: water,
        ) ??
        PlantAssetResolver.plantAsset(
          plant.canonicalSpeciesSlug,
          water: !water,
        );

    if (asset != null) {
      return Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: PlantDetailMetrics.speciesAssetWidth,
          height: PlantDetailMetrics.speciesAssetHeight,
          child: Image.asset(
            asset,
            fit: BoxFit.contain,
            alignment: Alignment.bottomCenter,
          ),
        ),
      );
    }

    return ColoredBox(
      color: theme.cream,
      child: Center(
        child: Icon(
          Icons.local_florist,
          size: 100,
          color: theme.deepGreen.withValues(alpha: 0.35),
        ),
      ),
    );
  }
}

class _PlantPhoto extends StatelessWidget {
  const _PlantPhoto({required this.plant, required this.source});

  final PlantEntity plant;
  final String source;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(source.trim());
    final fallback = _SpeciesImage(plant: plant);

    if (uri?.scheme == 'https' &&
        uri?.host == 'firebasestorage.googleapis.com') {
      return Image.network(
        source,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }

    final path = _localPath(uri, source);
    if (path == null) return fallback;
    return Image.file(
      File(path),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }

  String? _localPath(Uri? uri, String source) {
    if (RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(source)) return source;
    if (uri == null) return null;
    if (uri.scheme.isEmpty) return source;
    if (uri.scheme != 'file') return null;
    try {
      return uri.toFilePath();
    } on FormatException {
      return null;
    }
  }
}

class _CareStamp extends StatelessWidget {
  const _CareStamp({
    required this.icon,
    required this.label,
    required this.stateLabel,
    required this.done,
    required this.rotationDegrees,
    required this.semanticsLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final String stateLabel;
  final bool done;
  final double rotationDegrees;
  final String semanticsLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final radians = rotationDegrees * math.pi / 180;

    return Transform.rotate(
      angle: radians,
      child: Semantics(
        button: true,
        label: '$semanticsLabel, $stateLabel',
        child: InkResponse(
          onTap: onPressed,
          radius: 50,
          child: SizedBox(
            width: PlantDetailMetrics.stampSize,
            height: PlantDetailMetrics.stampSize,
            child: CustomPaint(
              painter: _StampBorderPainter(theme.deepGreen),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (done)
                    Icon(
                      Icons.check,
                      size: PlantDetailMetrics.stampIconSize,
                      color: theme.deepGreen,
                    )
                  else
                    Icon(
                      icon,
                      size: PlantDetailMetrics.stampIconSize,
                      color: theme.deepGreen,
                    ),
                  Text(
                    label,
                    style: theme.label.copyWith(
                      fontSize: PlantDetailMetrics.stampLabelFontSize,
                      letterSpacing: 1.6,
                      color: theme.deepGreen,
                    ),
                  ),
                  Text(
                    stateLabel,
                    style: theme.h2.copyWith(
                      fontSize: PlantDetailMetrics.stampStateFontSize,
                      color: theme.softInk,
                      height: 14 / 13,
                    ),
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

class _StampBorderPainter extends CustomPainter {
  const _StampBorderPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    canvas.drawCircle(
      center,
      49,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    const dashCount = 48;
    for (var i = 0; i < dashCount; i += 2) {
      final start = i * 2 * math.pi / dashCount;
      final end = (i + 1) * 2 * math.pi / dashCount;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: 44),
        start,
        end - start,
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
    }
  }

  @override
  bool shouldRepaint(_StampBorderPainter oldDelegate) =>
      color != oldDelegate.color;
}

class _WavyLinePainter extends CustomPainter {
  const _WavyLinePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..moveTo(0, size.height / 2);
    for (var x = 0.0; x < size.width; x += 12) {
      path.quadraticBezierTo(
        x + 6,
        x.toInt().isEven ? 1 : size.height - 1,
        x + 12,
        size.height / 2,
      );
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  @override
  bool shouldRepaint(_WavyLinePainter oldDelegate) =>
      color != oldDelegate.color;
}
