import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:piantala/core/theme/piantala_theme.dart';
import 'package:piantala/presentation/providers/plant_providers.dart';
import 'package:piantala/presentation/screens/plant_detail/widgets/plant_card.dart';
import 'package:piantala/presentation/widgets/common/wall_backdrop.dart';

class PlantDetailScreen extends ConsumerWidget {
  const PlantDetailScreen({required this.plantId, super.key});
  final String plantId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plantAsync = ref.watch(plantProvider(plantId));
    final piantala = Theme.of(context).extension<PiantalaTheme>()!;

    return Scaffold(
      body: plantAsync.when(
        data: (plant) {
          if (plant == null) {
            return const Center(child: Text('Pianta non trovata'));
          }

          return WallBackdrop(
            wallColor: piantala.floor,
            lightColor: piantala.cream,
            shadeColor: piantala.floorBorder,
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 24,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: PlantCard(plant: plant),
                  ),
                ),
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Errore: $err')),
      ),
    );
  }
}
