import 'dart:io';
import 'dart:math' as math;

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/domain/entities/plant_entity.dart';
import 'package:piantala/domain/entities/room_entity.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/providers/auth_providers.dart';
import 'package:piantala/presentation/providers/plant_providers.dart';
import 'package:piantala/presentation/providers/room_providers.dart';
import 'package:piantala/presentation/providers/species_search_providers.dart';
import 'package:piantala/presentation/screens/rooms/widgets/room_dialog.dart';
import 'package:piantala/presentation/utils/exposure_localization.dart';
import 'package:piantala/presentation/widgets/add_plant/add_plant_room_card.dart';
import 'package:piantala/presentation/widgets/add_plant/cultivation_method_card.dart';
import 'package:piantala/presentation/widgets/common/add_plant_metrics.dart';
import 'package:piantala/presentation/widgets/common/add_plant_stepper.dart';
import 'package:piantala/presentation/widgets/common/hanging_tag.dart';
import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';
import 'package:piantala/presentation/widgets/common/paper_depth.dart';
import 'package:piantala/presentation/widgets/common/paper_dialog.dart';
import 'package:piantala/presentation/widgets/common/paper_field_underline.dart';
import 'package:piantala/presentation/widgets/common/paper_tape.dart';
import 'package:piantala/presentation/widgets/common/paper_text_field.dart';
import 'package:piantala/presentation/widgets/common/paper_text_link.dart';
import 'package:piantala/presentation/widgets/common/torn_paper_sheet.dart';
import 'package:piantala/presentation/widgets/opb_contribution_sheet.dart';
import 'package:uuid/uuid.dart';

class AddPlantScreen extends ConsumerStatefulWidget {
  const AddPlantScreen({super.key});

  @override
  ConsumerState<AddPlantScreen> createState() => _AddPlantScreenState();
}

class _AddPlantScreenState extends ConsumerState<AddPlantScreen> {
  int _currentStep = 0;
  final _searchController = TextEditingController();
  final _manualNameController = TextEditingController();
  Map<String, dynamic>? _selectedSpecies;
  bool _isManualEntry = false;
  _SpeciesValidationError? _speciesValidationError;

  String _cultivationMethod = 'soil';
  String? _selectedRoomId;
  File? _selectedImage;
  bool _isSaving = false;
  bool _isCreatingDefaultRoom = false;
  bool _roomSelectionError = false;
  String? _roomCreateError;

  @override
  void dispose() {
    _searchController.dispose();
    _manualNameController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _selectedSpecies = null;
      _speciesValidationError = null;
    });
    ref.read(speciesSearchProvider.notifier).search(value);
  }

  void _enterManualEntry() {
    setState(() {
      _isManualEntry = true;
      _selectedSpecies = null;
      _speciesValidationError = null;
    });
  }

  void _toggleManualEntry() {
    setState(() {
      _isManualEntry = !_isManualEntry;
      _selectedSpecies = null;
      _speciesValidationError = null;
    });
  }

  void _selectSpecies(Map<String, dynamic> species) {
    final displayName = _displayCommonName(species);
    setState(() {
      _selectedSpecies = species;
      _speciesValidationError = null;
      _searchController.value = TextEditingValue(
        text: displayName,
        selection: TextSelection.collapsed(offset: displayName.length),
      );
    });
    FocusScope.of(context).unfocus();
  }

  String _scientificName(Map<String, dynamic> species) {
    final scientific = species['scientific_name'];
    if (scientific is String) return scientific;
    if (scientific is List && scientific.isNotEmpty) {
      return scientific.first.toString();
    }
    return '';
  }

  String _displayCommonName(Map<String, dynamic> species) {
    final commonName = (species['common_name'] as String?)?.trim();
    return _capitalizeFirst(
      commonName == null || commonName.isEmpty
          ? _scientificName(species)
          : commonName,
    );
  }

  void _clearSpeciesSearch() {
    _searchController.clear();
    _onSearchChanged('');
  }

  void _continue() {
    if (_currentStep == 0) {
      if (_isManualEntry) {
        if (_manualNameController.text.trim().isEmpty) {
          setState(() {
            _speciesValidationError = _SpeciesValidationError.manualName;
          });
          return;
        }
      } else if (_selectedSpecies == null) {
        setState(() {
          _speciesValidationError = _SpeciesValidationError.species;
        });
        return;
      }
    } else if (_currentStep == 1) {
      final rooms = ref.read(roomsProvider).valueOrNull ?? const [];
      if (_selectedRoomId == null ||
          !rooms.any((room) => room.id == _selectedRoomId)) {
        setState(() => _roomSelectionError = true);
        return;
      }
    } else {
      _savePlant();
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() => _currentStep++);
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: source,
      imageQuality: 70,
      maxWidth: 1024,
    );
    if (picked != null && mounted) {
      setState(() => _selectedImage = File(picked.path));
    }
  }

  Future<void> _savePlant() async {
    setState(() => _isSaving = true);
    try {
      final user = ref.read(currentUserProvider);
      if (user == null) throw Exception('Utente non autenticato');

      final repo = ref.read(plantRepositoryProvider);
      final plants = await repo.watchPlants().first;
      final newPosition = plants.length;
      final plantId = const Uuid().v4();

      final customName = _manualNameController.text.trim();
      String? speciesApiId;
      String? speciesCommonName;
      String? speciesScientificName;
      String? photoUrl;

      if (_selectedImage != null) {
        final storageRef = FirebaseStorage.instance.ref().child(
          'users/${user.uid}/plants/$plantId/'
          '${DateTime.now().toUtc().millisecondsSinceEpoch}.jpg',
        );

        await storageRef.putFile(
          _selectedImage!,
          SettableMetadata(contentType: 'image/jpeg'),
        );
        photoUrl = await storageRef.getDownloadURL();
      }

      if (!_isManualEntry && _selectedSpecies != null) {
        speciesApiId = _selectedSpecies!['pid']?.toString();
        speciesCommonName = _selectedSpecies!['common_name'] as String?;
        final scientific = _selectedSpecies!['scientific_name'];
        if (scientific is String) {
          speciesScientificName = scientific;
        } else if (scientific is List && scientific.isNotEmpty) {
          speciesScientificName = scientific.first.toString();
        }
      }

      final isHydro = _cultivationMethod == 'hydro';
      WateringConfigEntity? wateringConfig;
      if (speciesApiId != null && !isHydro) {
        try {
          final details = await ref.read(
            speciesDetailsProvider(speciesApiId).future,
          );
          wateringConfig = WateringConfigEntity(
            frequencyDays: details['wateringFrequencyDays'] as int? ?? 7,
          );
          if (photoUrl == null && details['imageUrl'] != null) {
            photoUrl = details['imageUrl'] as String?;
          }
        } catch (e) {
          wateringConfig = const WateringConfigEntity(frequencyDays: 7);
        }
      } else if (isHydro) {
        wateringConfig = const WateringConfigEntity(frequencyDays: 3);
        if (speciesApiId != null) {
          try {
            final details = await ref.read(
              speciesDetailsProvider(speciesApiId).future,
            );
            if (photoUrl == null && details['imageUrl'] != null) {
              photoUrl = details['imageUrl'] as String?;
            }
          } catch (_) {}
        }
      } else {
        wateringConfig = const WateringConfigEntity(frequencyDays: 7);
      }

      final fertilizingConfig = FertilizingConfigEntity(
        frequencyDays: isHydro ? 15 : 30,
      );
      final newPlant = PlantEntity(
        id: plantId,
        userId: user.uid,
        roomId: _selectedRoomId ?? 'unassigned',
        customName: customName,
        shelfPosition: newPosition,
        createdAt: DateTime.now(),
        speciesApiId: speciesApiId,
        speciesCommonName: speciesCommonName,
        speciesScientificName: speciesScientificName,
        photoUrl: photoUrl,
        wateringConfig: wateringConfig,
        fertilizingConfig: fertilizingConfig,
        cultivationMethod: _cultivationMethod,
      );

      await repo.addPlant(newPlant);

      if (mounted) {
        if (_isManualEntry || speciesApiId == null) {
          await OpbContributionSheet.show(
            context,
            userId: user.uid,
            plant: newPlant,
            prefillPid: customName,
          );
        }
        if (mounted) context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Errore: $e')));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _goBack() {
    if (_currentStep > 0) {
      FocusScope.of(context).unfocus();
      setState(() => _currentStep--);
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.piantala;
    final steps = [
      l10n.addPlantStepSpecies,
      l10n.addPlantStepPlace,
      l10n.addPlantStepPhoto,
    ];
    final statuses = [
      l10n.addPlantStepStatusCurrent,
      l10n.addPlantStepStatusComplete,
      l10n.addPlantStepStatusUpcoming,
    ];
    final semanticsLabels = [
      for (var index = 0; index < steps.length; index++)
        l10n.addPlantStepperSemantics(
          steps[index],
          index < _currentStep
              ? statuses[1]
              : index == _currentStep
              ? statuses[0]
              : statuses[2],
        ),
    ];
    final isSpeciesStep = _currentStep == 0;
    final footerTags = Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: AddPlantMetrics.footerTagWidth,
          child: HangingTag(
            key: const ValueKey('add-plant-back'),
            label: l10n.addPlantBack,
            variant: HangingTagVariant.secondary,
            mirrored: true,
            rotationDegrees: isSpeciesStep
                ? AddPlantMetrics.speciesBackTagRotationDegrees
                : null,
            onPressed: _isSaving ? null : _goBack,
          ),
        ),
        SizedBox(
          width: AddPlantMetrics.footerTagWidth,
          child: HangingTag(
            key: const ValueKey('add-plant-next'),
            label: _currentStep == 2 ? l10n.addPlantSave : l10n.addPlantNext,
            rotationDegrees: isSpeciesStep
                ? AddPlantMetrics.speciesNextTagRotationDegrees
                : null,
            onPressed: _isSaving ? null : _continue,
          ),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: theme.paperTan,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.xl,
                  AppSpacing.md,
                  0,
                ),
                child: _SpeciesPaperSheet(
                  footer: isSpeciesStep ? footerTags : null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: isSpeciesStep
                            ? const SizedBox(
                                height: AddPlantMetrics.iconPillMinimumTarget,
                              )
                            : Semantics(
                                button: true,
                                label: l10n.commonButtonClose,
                                child: IconButton(
                                  key: const ValueKey('add-plant-close'),
                                  tooltip: l10n.commonButtonClose,
                                  constraints: const BoxConstraints(
                                    minWidth:
                                        AddPlantMetrics.iconPillMinimumTarget,
                                    minHeight:
                                        AddPlantMetrics.iconPillMinimumTarget,
                                  ),
                                  padding: EdgeInsets.zero,
                                  onPressed: () => context.pop(),
                                  icon: Icon(
                                    Icons.close,
                                    color: theme.deepGreen,
                                  ),
                                ),
                              ),
                      ),
                      AddPlantStepper(
                        currentStep: _currentStep,
                        labels: steps,
                        semanticsLabels: semanticsLabels,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Expanded(
                        child: SingleChildScrollView(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          child: _buildCurrentStep(l10n),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (!isSpeciesStep)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.xxl,
                ),
                child: footerTags,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentStep(AppLocalizations l10n) {
    return switch (_currentStep) {
      0 => _buildSpeciesStep(l10n),
      1 => _buildRoomSelection(l10n),
      _ => _buildPhotoStep(l10n),
    };
  }

  Widget _buildSpeciesStep(AppLocalizations l10n) {
    final theme = context.piantala;
    final queryIsEmpty = _searchController.text.trim().isEmpty;
    final hasSelectedSpecies = _selectedSpecies != null;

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
        if (_isManualEntry) ...[
          PaperTextField(
            key: const ValueKey('add-plant-manual-name'),
            label: l10n.addPlantSpeciesManualNameLabel,
            hintText: l10n.addPlantSpeciesManualNameHint,
            controller: _manualNameController,
            wavyUnderline: true,
            labelFontSize: PaperComponentMetrics.paperFieldLabelFontSize,
            textCapitalization: TextCapitalization.words,
            onChanged: (_) => _clearManualNameValidation(),
          ),
          if (_speciesValidationError ==
              _SpeciesValidationError.manualName) ...[
            const SizedBox(height: AppSpacing.xs),
            _InlinePaperNote(text: l10n.addPlantSpeciesManualNameRequired),
          ],
          const SizedBox(height: AppSpacing.md),
          PaperTextLink(
            label: l10n.addPlantSpeciesManualEntry,
            onPressed: _toggleManualEntry,
          ),
        ] else ...[
          _buildSearchField(l10n),
          if (queryIsEmpty || hasSelectedSpecies) ...[
            const SizedBox(height: AddPlantMetrics.speciesSearchToNameGap),
            PaperTextField(
              key: const ValueKey('add-plant-custom-name'),
              label: l10n.addPlantSpeciesCustomNameLabel,
              hintText: l10n.addPlantSpeciesCustomNameHint,
              controller: _manualNameController,
              wavyUnderline: true,
              labelFontSize: PaperComponentMetrics.paperFieldLabelFontSize,
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: AddPlantMetrics.speciesNameToManualGap),
            _ManualEntryToggle(
              label: l10n.addPlantSpeciesManualToggle,
              selected: false,
              onTap: _toggleManualEntry,
            ),
          ] else ...[
            const SizedBox(
              height: AddPlantMetrics.speciesResultSpacingBeforeCards,
            ),
            _buildSearchResults(l10n),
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
              onPressed: _enterManualEntry,
            ),
          ],
          if (_speciesValidationError == _SpeciesValidationError.species) ...[
            const SizedBox(height: AppSpacing.xs),
            _InlinePaperNote(text: l10n.addPlantSpeciesSelectValidation),
          ],
        ],
      ],
    );
  }

  Widget _buildSearchField(AppLocalizations l10n) {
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
                    controller: _searchController,
                    onChanged: _onSearchChanged,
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
              if (_searchController.text.isNotEmpty)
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
                    onPressed: _clearSpeciesSearch,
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

  Widget _buildSearchResults(AppLocalizations l10n) {
    final query = _searchController.text.trim();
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
                    _selectedSpecies?['pid'] == visibleResults[index]['pid'],
                unknownName: l10n.commonUnknown,
                onTap: () => _selectSpecies(visibleResults[index]),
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
          _InlinePaperNote(text: l10n.addPlantSpeciesSearchError(error)),
    );
  }

  void _clearManualNameValidation() {
    if (_speciesValidationError == _SpeciesValidationError.manualName) {
      setState(() => _speciesValidationError = null);
    }
  }

  Widget _buildRoomSelection(AppLocalizations l10n) {
    final roomsState = ref.watch(roomsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _PlaceSectionTitle(text: l10n.addPlantPlaceTitle.toLowerCase()),
        const SizedBox(height: AppSpacing.sm),
        roomsState.when(
          data: (rooms) => rooms.isEmpty
              ? _buildEmptyRoomState(l10n)
              : Column(
                  children: [
                    for (var index = 0; index < rooms.length; index++) ...[
                      if (index > 0)
                        const SizedBox(
                          height: AddPlantMetrics.placeRoomCardSpacing,
                        ),
                      AddPlantRoomCard(
                        key: ValueKey('add-plant-room-${rooms[index].id}'),
                        name: rooms[index].name,
                        exposure: l10n.roomsExposure(
                          localizedExposure(rooms[index].exposure, l10n),
                        ),
                        selected: _selectedRoomId == rooms[index].id,
                        rotationDegrees: index.isEven
                            ? AddPlantMetrics.placeRoomCardFirstRotationDegrees
                            : AddPlantMetrics
                                  .placeRoomCardSecondRotationDegrees,
                        onSelected: () => setState(() {
                          _selectedRoomId = rooms[index].id;
                          _roomSelectionError = false;
                        }),
                      ),
                    ],
                  ],
                ),
          loading: () => Semantics(
            label: l10n.commonLoading,
            child: const Center(child: CircularProgressIndicator()),
          ),
          error: (error, _) =>
              _InlinePaperNote(text: l10n.addPlantRoomLoadingError(error)),
        ),
        if (_roomSelectionError) ...[
          const SizedBox(height: AppSpacing.xs),
          _InlinePaperNote(text: l10n.addPlantRoomSelectionValidation),
        ],
        if (_roomCreateError case final error?) ...[
          const SizedBox(height: AppSpacing.xs),
          _InlinePaperNote(text: l10n.addPlantRoomCreateError(error)),
        ],
        const SizedBox(height: AddPlantMetrics.placeNewRoomLinkDistance),
        SizedBox(
          height: AddPlantMetrics.placeNewRoomLinkHeight,
          child: Center(
            child: PaperTextLink(
              label: '+ ${l10n.roomDialogNewTitle}',
              uppercaseLabel: true,
              wavyUnderline: true,
              letterSpacing: AddPlantMetrics.placeNewRoomLinkLetterSpacing,
              onPressed: _openNewRoomDialog,
            ),
          ),
        ),
        const SizedBox(height: AddPlantMetrics.placeCultivationTitleGap),
        _PlaceSectionTitle(text: l10n.addPlantCultivationTitle.toLowerCase()),
        const SizedBox(height: AddPlantMetrics.placeCultivationCardTopGap),
        Row(
          children: [
            CultivationMethodCard(
              key: const ValueKey('add-plant-cultivation-soil'),
              method: CultivationMethod.soil,
              label: l10n.addPlantCultivationSoil,
              selected: _cultivationMethod == 'soil',
              onSelected: () => setState(() => _cultivationMethod = 'soil'),
            ),
            const SizedBox(
              width:
                  AddPlantMetrics.placeCultivationCardSecondLeft -
                  AddPlantMetrics.placeCultivationCardWidth,
            ),
            CultivationMethodCard(
              key: const ValueKey('add-plant-cultivation-hydro'),
              method: CultivationMethod.hydro,
              label: l10n.addPlantCultivationHydro,
              selected: _cultivationMethod == 'hydro',
              onSelected: () => setState(() => _cultivationMethod = 'hydro'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEmptyRoomState(AppLocalizations l10n) {
    final theme = context.piantala;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.addPlantRoomEmptyTitle,
          style: theme.body.copyWith(color: theme.ink),
        ),
        Text(
          l10n.addPlantRoomEmptyBody,
          style: theme.body.copyWith(color: theme.softInk),
        ),
        PaperTextLink(
          key: const ValueKey('add-plant-create-default-room'),
          label: l10n.addPlantRoomCreateDefault,
          enabled: !_isCreatingDefaultRoom,
          onPressed: _createDefaultRoom,
        ),
      ],
    );
  }

  Future<void> _createDefaultRoom() async {
    if (_isCreatingDefaultRoom) return;
    setState(() {
      _isCreatingDefaultRoom = true;
      _roomCreateError = null;
    });
    try {
      final user = ref.read(currentUserProvider);
      if (user == null) throw StateError('Utente non autenticato');
      final room = RoomEntity(
        id: const Uuid().v4(),
        userId: user.uid,
        name: AppLocalizations.of(context)!.addPlantRoomDefaultName,
        exposure: 'UNKNOWN',
        createdAt: DateTime.now().toUtc(),
      );
      await ref.read(roomRepositoryProvider).addRoom(room);
      if (mounted) {
        setState(() {
          _selectedRoomId = room.id;
          _roomSelectionError = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() => _roomCreateError = error.toString());
      }
    } finally {
      if (mounted) setState(() => _isCreatingDefaultRoom = false);
    }
  }

  Future<void> _openNewRoomDialog() async {
    await showPaperDialog<void>(
      context: context,
      builder: (context) => const RoomDialog(),
    );
  }

  Widget _buildPhotoStep(AppLocalizations l10n) {
    final theme = context.piantala;
    return Column(
      children: [
        if (_selectedImage != null)
          Image.file(
            _selectedImage!,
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
              onPressed: () => _pickImage(ImageSource.gallery),
              icon: const Icon(Icons.photo_library),
              label: Text(l10n.addPlantPhotoGallery),
            ),
            TextButton.icon(
              onPressed: () => _pickImage(ImageSource.camera),
              icon: const Icon(Icons.camera_alt),
              label: Text(l10n.addPlantPhotoCamera),
            ),
          ],
        ),
      ],
    );
  }
}

enum _SpeciesValidationError { species, manualName }

String _capitalizeFirst(String value) {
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
    final commonName = _capitalizeFirst(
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

class _PlaceSectionTitle extends StatelessWidget {
  const _PlaceSectionTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    return Transform.rotate(
      angle: AddPlantMetrics.placeTitleRotationDegrees * math.pi / 180,
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: theme.h2.copyWith(
          color: theme.deepGreen,
          fontSize: AddPlantMetrics.placeTitleFontSize,
          height: AddPlantMetrics.placeTitleLineHeight,
        ),
      ),
    );
  }
}

class _SpeciesPaperSheet extends StatelessWidget {
  const _SpeciesPaperSheet({required this.child, this.footer});

  final Widget child;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    final footerReserve = footer == null
        ? 0.0
        : AddPlantMetrics.speciesSheetFooterReserve;
    return Transform.rotate(
      angle: AddPlantMetrics.speciesSheetRotationDegrees * math.pi / 180,
      child: CustomPaint(
        painter: _SpeciesPaperPainter(
          fillColor: theme.paper,
          inkColor: theme.ink,
          sproutColor: theme.sproutGreen,
          bodyBottomInset: footerReserve,
        ),
        child: Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              bottom: footerReserve,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.sm + AddPlantMetrics.speciesSheetTapeHeight / 2,
                  AppSpacing.md,
                  AppSpacing.sm + 9,
                ),
                child: child,
              ),
            ),
            if (footer != null)
              Positioned(
                left: AppSpacing.lg,
                right: AppSpacing.lg,
                bottom: AddPlantMetrics.speciesTagOverlapBelowSheet,
                child: Transform.rotate(
                  angle:
                      -AddPlantMetrics.speciesSheetRotationDegrees *
                      math.pi /
                      180,
                  child: footer,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SpeciesPaperPainter extends CustomPainter {
  const _SpeciesPaperPainter({
    required this.fillColor,
    required this.inkColor,
    required this.sproutColor,
    required this.bodyBottomInset,
  });

  final Color fillColor;
  final Color inkColor;
  final Color sproutColor;
  final double bodyBottomInset;

  @override
  void paint(Canvas canvas, Size size) {
    final body = irregularRectPath(
      Rect.fromLTRB(
        0,
        AddPlantMetrics.speciesSheetTapeHeight / 2,
        size.width,
        size.height - bodyBottomInset,
      ),
      seed: 8,
    );
    paintPaperDepth(
      canvas,
      body,
      layers: AddPlantMetrics.speciesPaperShadowLayers,
    );
    canvas
      ..drawPath(body, Paint()..color = fillColor)
      ..drawPath(
        body,
        Paint()
          ..color = inkColor
          ..strokeWidth = AddPlantMetrics.speciesSheetBorderWidth
          ..style = PaintingStyle.stroke,
      );
    paintPaperTape(
      canvas: canvas,
      center: const Offset(
        AddPlantMetrics.speciesSheetTapeLeft +
            AddPlantMetrics.speciesSheetTapeWidth / 2,
        AddPlantMetrics.speciesSheetTapeHeight / 2,
      ),
      width: AddPlantMetrics.speciesSheetTapeWidth,
      height: AddPlantMetrics.speciesSheetTapeHeight,
      fillColor: sproutColor,
      borderColor: inkColor,
      fillOpacity: AddPlantMetrics.speciesTapeFillOpacity,
      borderOpacity: AddPlantMetrics.speciesTapeBorderOpacity,
      strokeWidth: AddPlantMetrics.speciesSheetBorderWidth,
      serrated: true,
    );
  }

  @override
  bool shouldRepaint(_SpeciesPaperPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor ||
      inkColor != oldDelegate.inkColor ||
      sproutColor != oldDelegate.sproutColor ||
      bodyBottomInset != oldDelegate.bodyBottomInset;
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

class _InlinePaperNote extends StatelessWidget {
  const _InlinePaperNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    return TornPaperSheet(
      color: TornPaperColor.paperTan,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Text(text, style: theme.body.copyWith(color: theme.terracotta)),
    );
  }
}
