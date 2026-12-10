import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/domain/entities/plant_entity.dart';
import 'package:piantala/presentation/providers/species_search_providers.dart';
import 'package:piantala/presentation/screens/plant_detail/plant_detail_metrics.dart';
import 'package:piantala/presentation/screens/plant_detail/widgets/plant_card_back.dart';
import 'package:piantala/presentation/screens/plant_detail/widgets/plant_card_front.dart';

class PlantCard extends ConsumerStatefulWidget {
  const PlantCard({required this.plant, super.key});

  final PlantEntity plant;

  @override
  ConsumerState<PlantCard> createState() => _PlantCardState();
}

class _PlantCardState extends ConsumerState<PlantCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flipController;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: PlantDetailMetrics.flipDuration,
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  Future<void> _toggleFlip() async {
    final target = _flipController.value >= 0.5 ? 0.0 : 1.0;
    if (MediaQuery.of(context).disableAnimations) {
      _flipController.value = target;
      return;
    }
    await _flipController.animateTo(
      target,
      duration: PlantDetailMetrics.flipDuration,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final plant = widget.plant;
    final theme = context.piantala;
    final speciesApiId = plant.speciesApiId?.trim();
    final speciesDetails = speciesApiId != null && speciesApiId.isNotEmpty
        ? ref.watch(speciesDetailsProvider(speciesApiId))
        : null;

    return Transform.rotate(
      angle: PlantDetailMetrics.cardRotation,
      child: SizedBox(
        width: PlantDetailMetrics.cardWidth,
        height: PlantDetailMetrics.cardHeight,
        child: AnimatedBuilder(
          animation: _flipController,
          builder: (context, _) {
            final t = _flipController.value;
            final backIsActive = t >= 0.5;
            final frontAngle = -math.pi * math.min(t, 0.5);
            final backAngle = -math.pi * (1 - math.max(t, 0.5));
            final pageAngle = math.pi * (t <= 0.5 ? t : 1 - t);
            final shadeOpacity = 0.25 * math.sin(pageAngle);
            void flip() => unawaited(_toggleFlip());

            return Stack(
              fit: StackFit.expand,
              children: [
                _pageFace(
                  active: !backIsActive,
                  angle: frontAngle,
                  child: PlantCardFront(plant: plant, onFlip: flip),
                ),
                _pageFace(
                  active: backIsActive,
                  angle: backAngle,
                  child: PlantCardBack(
                    plant: plant,
                    speciesDetails: speciesDetails,
                    onFlip: flip,
                  ),
                ),
                IgnorePointer(
                  child: ColoredBox(
                    color: theme.ink.withValues(alpha: shadeOpacity),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _pageFace({
    required bool active,
    required double angle,
    required Widget child,
  }) {
    return IgnorePointer(
      ignoring: !active,
      child: ExcludeSemantics(
        excluding: !active,
        child: Opacity(
          opacity: active ? 1 : 0,
          child: Transform(
            alignment: Alignment.centerLeft,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: Align(alignment: Alignment.topCenter, child: child),
          ),
        ),
      ),
    );
  }
}
