import 'dart:io';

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
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_stepper.dart';
import 'package:piantala/presentation/screens/add_plant/widgets/photo_step.dart';
import 'package:piantala/presentation/screens/add_plant/widgets/place_step.dart';
import 'package:piantala/presentation/screens/add_plant/widgets/species_paper_sheet.dart';
import 'package:piantala/presentation/screens/add_plant/widgets/species_step.dart';
import 'package:piantala/presentation/screens/rooms/widgets/room_dialog.dart';
import 'package:piantala/presentation/widgets/common/hanging_tag.dart';
import 'package:piantala/presentation/widgets/common/paper_dialog.dart';
import 'package:piantala/presentation/widgets/common/wall_backdrop.dart';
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
  SpeciesValidationError? _speciesValidationError;

  String _cultivationMethod = 'soil';
  String? _selectedRoomId;
  File? _selectedImage;
  String? _photoError;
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
    return capitalizeFirst(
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
            _speciesValidationError = SpeciesValidationError.manualName;
          });
          return;
        }
      } else if (_selectedSpecies == null) {
        setState(() {
          _speciesValidationError = SpeciesValidationError.species;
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
    if (mounted) setState(() => _photoError = null);
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        imageQuality: 70,
        maxWidth: 1024,
      );
      if (picked != null && mounted) {
        setState(() => _selectedImage = File(picked.path));
      }
    } catch (error) {
      if (mounted) {
        setState(
          () => _photoError = AppLocalizations.of(
            context,
          )!.addPlantPhotoPickerError(error),
        );
      }
    }
  }

  Future<void> _savePlant() async {
    setState(() {
      _isSaving = true;
      _photoError = null;
    });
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
        setState(
          () =>
              _photoError = AppLocalizations.of(context)!.addPlantSaveError(e),
        );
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
      backgroundColor: Colors.transparent,
      body: WallBackdrop(
        wallColor: theme.paperTan,
        lightColor: theme.cream,
        shadeColor: theme.cabinetSide,
        child: SafeArea(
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
                  child: SpeciesPaperSheet(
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
      ),
    );
  }

  Widget _buildCurrentStep(AppLocalizations l10n) {
    return switch (_currentStep) {
      0 => SpeciesStep(
        searchController: _searchController,
        manualNameController: _manualNameController,
        isManualEntry: _isManualEntry,
        selectedSpecies: _selectedSpecies,
        validationError: _speciesValidationError,
        onSearchChanged: _onSearchChanged,
        onClearSearch: _clearSpeciesSearch,
        onSelectSpecies: _selectSpecies,
        onToggleManualEntry: _toggleManualEntry,
        onEnterManualEntry: _enterManualEntry,
        onClearManualNameValidation: _clearManualNameValidation,
      ),
      1 => PlaceStep(
        selectedRoomId: _selectedRoomId,
        cultivationMethod: _cultivationMethod,
        roomSelectionError: _roomSelectionError,
        roomCreateError: _roomCreateError,
        isCreatingDefaultRoom: _isCreatingDefaultRoom,
        onSelectRoom: (id) => setState(() {
          _selectedRoomId = id;
          _roomSelectionError = false;
        }),
        onCreateDefaultRoom: _createDefaultRoom,
        onOpenNewRoomDialog: _openNewRoomDialog,
        onSelectCultivationMethod: (method) =>
            setState(() => _cultivationMethod = method),
      ),
      _ => PhotoStep(
        plantName: _photoPlantName(),
        selectedImage: _selectedImage,
        error: _photoError,
        onPickImage: _pickImage,
      ),
    };
  }

  String _photoPlantName() {
    final customName = _manualNameController.text.trim();
    if (customName.isNotEmpty) return customName;
    if (_selectedSpecies != null) return _displayCommonName(_selectedSpecies!);
    return '';
  }

  void _clearManualNameValidation() {
    if (_speciesValidationError == SpeciesValidationError.manualName) {
      setState(() => _speciesValidationError = null);
    }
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
}
