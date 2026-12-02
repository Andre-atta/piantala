import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/providers/species_search_providers.dart';
import 'package:piantala/presentation/screens/add_plant/widgets/inline_paper_note.dart';
import 'package:piantala/presentation/widgets/common/add_plant_metrics.dart';
import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';
import 'package:piantala/presentation/widgets/common/paper_field_underline.dart';
import 'package:piantala/presentation/widgets/common/paper_text_field.dart';
import 'package:piantala/presentation/widgets/common/paper_text_link.dart';

/// Errore di validazione del passo Specie.
enum SpeciesValidationError { species, manualName }

/// Passo 1 di Aggiungi pianta: ricerca specie o inserimento manuale.
class SpeciesStep extends ConsumerWidget {
  const SpeciesStep({
    required this.searchController,
    required this.manualNameController,
    required this.isManualEntry,
    required this.selectedSpecies,
    required this.validationError,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onSelectSpecies,
    required this.onToggleManualEntry,
    required this.onEnterManualEntry,
    required this.onClearManualNameValidation,
    super.key,
  });

  final TextEditingController searchController;
  final TextEditingController manualNameController;
  final bool isManualEntry;
  final Map<String, dynamic>? selectedSpecies;
  final SpeciesValidationError? validationError;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<Map<String, dynamic>> onSelectSpecies;
  final VoidCallback onToggleManualEntry;
  final VoidCallback onEnterManualEntry;
  final VoidCallback onClearManualNameValidation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;
    final queryIsEmpty = searchController.text.trim().isEmpty;
    final hasSelectedSpecies = selectedSpecies != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Transform.rotate(
          angle: AddPlantMetrics.speciesTitleRotationDegrees * math.pi / 180,
          alignment: Alignment.centerLeft,
          child: Text(
            l10n.addPlantSpeciesTitle,
            key: const ValueKey('add-plant-species-title'),
            style: theme.h2.copyWith(
              color: theme.deepGreen,
              fontSize: AddPlantMetrics.speciesTitleFontSize,
              height: AddPlantMetrics.speciesTitleLineHeight,
            ),
            textHeightBehavior: const TextHeightBehavior(
              applyHeightToFirstAscent: false,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        if (isManualEntry) ...[
          PaperTextField(
            key: const ValueKey('add-plant-manual-name'),
            label: l10n.addPlantSpeciesManualNameLabel,
            hintText: l10n.addPlantSpeciesManualNameHint,
            controller: manualNameController,
            wavyUnderline: true,
            labelFontSize: PaperComponentMetrics.paperFieldLabelFontSize,
            textCapitalization: TextCapitalization.words,
            onChanged: (_) => onClearManualNameValidation(),
          ),
          if (validationError == SpeciesValidationError.manualName) ...[
            const SizedBox(height: AppSpacing.xs),
            InlinePaperNote(text: l10n.addPlantSpeciesManualNameRequired),
          ],
          const SizedBox(height: AppSpacing.md),
          PaperTextLink(
            label: l10n.addPlantSpeciesManualEntry,
            onPressed: onToggleManualEntry,
          ),
        ] else ...[
          _buildSearchField(context, l10n),
          if (queryIsEmpty || hasSelectedSpecies) ...[
            const SizedBox(height: AddPlantMetrics.speciesSearchToNameGap),
            PaperTextField(
              key: const ValueKey('add-plant-custom-name'),
              label: l10n.addPlantSpeciesCustomNameLabel,
              hintText: l10n.addPlantSpeciesCustomNameHint,
              controller: manualNameController,
              wavyUnderline: true,
              labelFontSize: PaperComponentMetrics.paperFieldLabelFontSize,
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: AddPlantMetrics.speciesNameToManualGap),
            _ManualEntryToggle(
              label: l10n.addPlantSpeciesManualToggle,
              selected: false,
              onTap: onToggleManualEntry,
            ),
          ] else ...[
            const SizedBox(
              height: AddPlantMetrics.speciesResultSpacingBeforeCards,
            ),
            _buildSearchResults(context, ref, l10n),
            SizedBox(
              height: AddPlantMetrics.speciesResultDividerHeight,
              child: CustomPaint(
                painter: _SpeciesDividerPainter(color: theme.ink),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            PaperTextLink(
              label: l10n.addPlantSpeciesManualEntry,
              uppercaseLabel: true,
              wavyUnderline: true,
              onPressed: onEnterManualEntry,
            ),
          ],
          if (validationError == SpeciesValidationError.species) ...[
            const SizedBox(height: AppSpacing.xs),
            InlinePaperNote(text: l10n.addPlantSpeciesSelectValidation),
          ],
        ],
      ],
    );
  }

  Widget _buildSearchField(BuildContext context, AppLocalizations l10n) {
    final theme = context.piantala;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.addPlantSpeciesLabel.toUpperCase(),
          style: theme.label.copyWith(
            color: theme.deepGreen,
            fontSize: PaperComponentMetrics.paperFieldLabelFontSize,
          ),
        ),
        SizedBox(
          height: PaperComponentMetrics.paperFieldMinimumHeight,
          child: Row(
            children: [
              Icon(Icons.search, color: theme.deepGreen),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Semantics(
                  textField: true,
                  label: l10n.addPlantSpeciesSearchSemantics,
                  child: TextField(
                    key: const ValueKey('add-plant-species-search'),
                    controller: searchController,
                    onChanged: onSearchChanged,
                    textInputAction: TextInputAction.search,
                    style: theme.body.copyWith(color: theme.ink),
                    cursorColor: theme.deepGreen,
                    decoration: InputDecoration(
                      hintText: l10n.addPlantSpeciesSearchHint,
                      hintStyle: theme.body.copyWith(color: theme.softInk),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                      ),
                      isDense: true,
                    ),
                  ),
                ),
              ),
              if (searchController.text.isNotEmpty)
                Semantics(
                  button: true,
                  label: l10n.commonButtonClose,
                  child: IconButton(
                    key: const ValueKey('add-plant-search-clear'),
                    tooltip: l10n.commonButtonClose,
                    constraints: const BoxConstraints(
                      minWidth: AddPlantMetrics.iconPillMinimumTarget,
                      minHeight: AddPlantMetrics.iconPillMinimumTarget,
                    ),
                    onPressed: onClearSearch,
                    icon: Icon(Icons.close, color: theme.softInk),
                  ),
                ),
            ],
          ),
        ),
        const PaperFieldUnderline(),
      ],
    );
  }

  Widget _buildSearchResults(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    final query = searchController.text.trim();
    if (query.length < 3) return const SizedBox.shrink();

    final searchState = ref.watch(speciesSearchProvider);
    return searchState.when(
      data: (results) {
        if (results.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Text(
              l10n.addPlantSpeciesNoResults,
              style: context.piantala.body.copyWith(
                color: context.piantala.softInk,
              ),
            ),
          );
        }
        final visibleResults = results.take(5).toList();
        return Column(
          children: [
            for (var index = 0; index < visibleResults.length; index++) ...[
              _SpeciesResultCard(
                key: ValueKey(
                  'add-plant-species-result-${visibleResults[index]['pid']}',
                ),
                species: visibleResults[index],
                selected:
                    selectedSpecies?['pid'] == visibleResults[index]['pid'],
                unknownName: l10n.commonUnknown,
                onTap: () => onSelectSpecies(visibleResults[index]),
              ),
            ],
          ],
        );
      },
      loading: () => Semantics(
        label: l10n.commonLoading,
        child: const Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Center(
            child: CircularProgressIndicator(strokeWidth: AppStroke.line),
          ),
        ),
      ),
      error: (error, _) =>
          InlinePaperNote(text: l10n.addPlantSpeciesSearchError(error)),
    );
  }
}

String capitalizeFirst(String value) {
  if (value.isEmpty) return value;
  return '${value.substring(0, 1).toUpperCase()}${value.substring(1)}';
}

class _ManualEntryCheckboxPainter extends CustomPainter {
  const _ManualEntryCheckboxPainter({
    required this.ink,
    required this.fill,
    required this.selected,
  });

  final Color ink;
  final Color fill;
  final bool selected;

  @override
  void paint(Canvas canvas, Size size) {
    final points = <Offset>[
      Offset(size.width * 0.04, size.height * 0.02),
      Offset(size.width * 0.94, size.height * 0.06),
      Offset(size.width * 0.98, size.height * 0.94),
      Offset(size.width * 0.02, size.height * 0.98),
    ];
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    path.close();

    canvas
      ..drawPath(path, Paint()..color = fill)
      ..drawPath(
        path,
        Paint()
          ..color = ink
          ..strokeWidth = AddPlantMetrics.speciesSheetBorderWidth
          ..style = PaintingStyle.stroke,
      );
    if (selected) {
      canvas.drawPath(
        Path()
          ..moveTo(size.width * 0.22, size.height * 0.52)
          ..lineTo(size.width * 0.43, size.height * 0.74)
          ..lineTo(size.width * 0.8, size.height * 0.27),
        Paint()
          ..color = ink
          ..strokeWidth = AddPlantMetrics.speciesSheetBorderWidth
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(_ManualEntryCheckboxPainter oldDelegate) =>
      ink != oldDelegate.ink ||
      fill != oldDelegate.fill ||
      selected != oldDelegate.selected;
}

class _ManualEntryToggle extends StatelessWidget {
  const _ManualEntryToggle({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    const checkboxSize = AddPlantMetrics.speciesManualCheckboxSize;
    return Semantics(
      button: true,
      toggled: selected,
      label: label,
      onTap: onTap,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AddPlantMetrics.iconPillMinimumTarget,
            ),
            child: Row(
              children: [
                SizedBox.square(
                  key: const ValueKey('add-plant-manual-checkbox'),
                  dimension: checkboxSize,
                  child: CustomPaint(
                    painter: _ManualEntryCheckboxPainter(
                      ink: theme.ink,
                      fill: selected ? theme.sproutGreen : theme.paper,
                      selected: selected,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    label,
                    style: theme.body.copyWith(
                      color: theme.ink,
                      fontSize: AddPlantMetrics.speciesManualLabelFontSize,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SpeciesResultCard extends StatelessWidget {
  const _SpeciesResultCard({
    required this.species,
    required this.selected,
    required this.unknownName,
    required this.onTap,
    super.key,
  });

  final Map<String, dynamic> species;
  final bool selected;
  final String unknownName;
  final VoidCallback onTap;

  String _scientificName() {
    final scientific = species['scientific_name'];
    if (scientific is String) return scientific;
    if (scientific is List && scientific.isNotEmpty) {
      return scientific.first.toString();
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final scientificName = _scientificName();
    final rawCommonName = (species['common_name'] as String?)?.trim();
    final commonName = capitalizeFirst(
      rawCommonName == null || rawCommonName.isEmpty
          ? unknownName
          : rawCommonName,
    );
    final showCommonName =
        scientificName.isEmpty ||
        commonName.toLowerCase() != scientificName.trim().toLowerCase();
    final semanticsLabel = !showCommonName
        ? scientificName
        : scientificName.isEmpty
        ? commonName
        : '$commonName, $scientificName';

    return Semantics(
      button: true,
      selected: selected,
      label: semanticsLabel,
      onTap: onTap,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AddPlantMetrics.speciesResultCardHeight,
            ),
            child: CustomPaint(
              painter: selected
                  ? _SpeciesResultPainter(
                      fill: theme.sproutGreen,
                      ink: theme.ink,
                    )
                  : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (showCommonName)
                        Text(
                          commonName,
                          style: theme.body.copyWith(
                            color: theme.ink,
                            fontSize: AddPlantMetrics.speciesResultNameFontSize,
                            height: AddPlantMetrics.speciesResultNameLineHeight,
                          ),
                        ),
                      if (scientificName.isNotEmpty)
                        Text(
                          scientificName,
                          style: theme.body.copyWith(
                            color: theme.deepGreen,
                            fontSize:
                                AddPlantMetrics.speciesResultScientificFontSize,
                            height: AddPlantMetrics
                                .speciesResultScientificLineHeight,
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

class _SpeciesResultPainter extends CustomPainter {
  const _SpeciesResultPainter({required this.fill, required this.ink});

  final Color fill;
  final Color ink;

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
    canvas
      ..drawPath(path, Paint()..color = fill)
      ..drawPath(
        path,
        Paint()
          ..color = ink
          ..strokeWidth = AddPlantMetrics.iconPillOutlineWidth
          ..style = PaintingStyle.stroke,
      );
  }

  @override
  bool shouldRepaint(_SpeciesResultPainter oldDelegate) =>
      fill != oldDelegate.fill || ink != oldDelegate.ink;
}

class _SpeciesDividerPainter extends CustomPainter {
  const _SpeciesDividerPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, size.height * 0.55)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.2,
        size.width * 0.5,
        size.height * 0.55,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.9,
        size.width,
        size.height * 0.45,
      );
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = AddPlantMetrics.iconPillOutlineWidth
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(_SpeciesDividerPainter oldDelegate) =>
      color != oldDelegate.color;
}
