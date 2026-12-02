import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/providers/room_providers.dart';
import 'package:piantala/presentation/screens/add_plant/widgets/add_plant_room_card.dart';
import 'package:piantala/presentation/screens/add_plant/widgets/cultivation_method_card.dart';
import 'package:piantala/presentation/screens/add_plant/widgets/inline_paper_note.dart';
import 'package:piantala/presentation/utils/exposure_localization.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';
import 'package:piantala/presentation/widgets/common/paper_text_link.dart';

/// Passo 2 di Aggiungi pianta: scelta della stanza e del metodo di coltivazione.
class PlaceStep extends ConsumerWidget {
  const PlaceStep({
    required this.selectedRoomId,
    required this.cultivationMethod,
    required this.roomSelectionError,
    required this.roomCreateError,
    required this.isCreatingDefaultRoom,
    required this.onSelectRoom,
    required this.onCreateDefaultRoom,
    required this.onOpenNewRoomDialog,
    required this.onSelectCultivationMethod,
    super.key,
  });

  final String? selectedRoomId;
  final String cultivationMethod;
  final bool roomSelectionError;
  final String? roomCreateError;
  final bool isCreatingDefaultRoom;
  final ValueChanged<String> onSelectRoom;
  final VoidCallback onCreateDefaultRoom;
  final VoidCallback onOpenNewRoomDialog;
  final ValueChanged<String> onSelectCultivationMethod;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final roomsState = ref.watch(roomsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _PlaceSectionTitle(text: l10n.addPlantPlaceTitle.toLowerCase()),
        const SizedBox(height: AppSpacing.sm),
        roomsState.when(
          data: (rooms) => rooms.isEmpty
              ? _buildEmptyRoomState(context, l10n)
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
                        selected: selectedRoomId == rooms[index].id,
                        rotationDegrees: index.isEven
                            ? AddPlantMetrics.placeRoomCardFirstRotationDegrees
                            : AddPlantMetrics
                                  .placeRoomCardSecondRotationDegrees,
                        onSelected: () => onSelectRoom(rooms[index].id),
                      ),
                    ],
                  ],
                ),
          loading: () => Semantics(
            label: l10n.commonLoading,
            child: const Center(child: CircularProgressIndicator()),
          ),
          error: (error, _) =>
              InlinePaperNote(text: l10n.addPlantRoomLoadingError(error)),
        ),
        if (roomSelectionError) ...[
          const SizedBox(height: AppSpacing.xs),
          InlinePaperNote(text: l10n.addPlantRoomSelectionValidation),
        ],
        if (roomCreateError case final error?) ...[
          const SizedBox(height: AppSpacing.xs),
          InlinePaperNote(text: l10n.addPlantRoomCreateError(error)),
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
              onPressed: onOpenNewRoomDialog,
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
              selected: cultivationMethod == 'soil',
              onSelected: () => onSelectCultivationMethod('soil'),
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
              selected: cultivationMethod == 'hydro',
              onSelected: () => onSelectCultivationMethod('hydro'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEmptyRoomState(BuildContext context, AppLocalizations l10n) {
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
          enabled: !isCreatingDefaultRoom,
          onPressed: onCreateDefaultRoom,
        ),
      ],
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
