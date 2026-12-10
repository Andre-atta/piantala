import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/domain/entities/plant_entity.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/providers/plant_detail_providers.dart';
import 'package:piantala/presentation/providers/plant_providers.dart';
import 'package:piantala/presentation/screens/plant_detail/plant_detail_metrics.dart';
import 'package:piantala/presentation/screens/plant_detail/widgets/plant_card.dart';
import 'package:piantala/presentation/widgets/common/room_page_indicator.dart';
import 'package:piantala/presentation/widgets/common/wall_backdrop.dart';

class PlantDetailScreen extends ConsumerWidget {
  const PlantDetailScreen({required this.plantId, super.key});

  final String plantId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plantAsync = ref.watch(plantProvider(plantId));

    return Scaffold(
      body: plantAsync.when(
        data: (plant) {
          if (plant == null) {
            return const Center(child: Text('Pianta non trovata'));
          }

          final groupAsync = ref.watch(plantDetailGroupProvider(plant.roomId));
          return groupAsync.when(
            data: (plants) {
              final initialPage = plants.indexWhere(
                (item) => item.id == plant.id,
              );
              if (initialPage < 0) {
                return const Center(child: Text('Pianta non trovata'));
              }
              return _PlantDetailPages(
                key: ValueKey(plant.id),
                plants: plants,
                initialPage: initialPage,
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Center(child: Text('Errore: $error')),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Errore: $error')),
      ),
    );
  }
}

class _PlantDetailPages extends StatefulWidget {
  const _PlantDetailPages({
    required this.plants,
    required this.initialPage,
    super.key,
  });

  final List<PlantEntity> plants;
  final int initialPage;

  @override
  State<_PlantDetailPages> createState() => _PlantDetailPagesState();
}

class _PlantDetailPagesState extends State<_PlantDetailPages> {
  late final PageController _pageController;
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialPage;
    _pageController = PageController(initialPage: widget.initialPage);
  }

  @override
  void didUpdateWidget(covariant _PlantDetailPages oldWidget) {
    super.didUpdateWidget(oldWidget);
    final currentPlantId = oldWidget.plants[_currentPage].id;
    var nextPage = widget.plants.indexWhere(
      (plant) => plant.id == currentPlantId,
    );
    if (nextPage < 0) {
      nextPage = widget.plants.indexWhere(
        (plant) => plant.id == oldWidget.plants[oldWidget.initialPage].id,
      );
    }
    if (nextPage < 0 || nextPage == _currentPage) return;

    _currentPage = nextPage;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _pageController.hasClients) {
        _pageController.jumpToPage(nextPage);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = context.piantala;
    final hasMultiplePlants = widget.plants.length > 1;
    final count = widget.plants.length;

    return WallBackdrop(
      wallColor: theme.floor,
      lightColor: theme.cream,
      shadeColor: theme.floorBorder,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm + AppSpacing.xs / 2,
              vertical: AppSpacing.lg,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: PlantDetailMetrics.cardWidth,
                height:
                    PlantDetailMetrics.cardHeight +
                    (hasMultiplePlants
                        ? PlantDetailMetrics.minimumTarget + AppSpacing.xs
                        : 0),
                child: Column(
                  children: [
                    if (hasMultiplePlants)
                      SizedBox(
                        height: PlantDetailMetrics.minimumTarget,
                        child: count <= PlantDetailMetrics.maxDottedPlantPages
                            ? Center(
                                child: SizedBox(
                                  width:
                                      count * PlantDetailMetrics.minimumTarget,
                                  child: RoomPageIndicator(
                                    pageCount: count,
                                    currentPage: _currentPage,
                                    onPageSelected: _selectPage,
                                    semanticsLabelBuilder:
                                        localizations.plantDetailPageSemantics,
                                  ),
                                ),
                              )
                            : Semantics(
                                label: localizations.plantDetailPageSemantics(
                                  _currentPage + 1,
                                  count,
                                ),
                                child: ExcludeSemantics(
                                  child: Center(
                                    child: Text(
                                      '${_currentPage + 1} / $count',
                                      style: theme.label.copyWith(
                                        color: theme.deepGreen,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                      ),
                    if (hasMultiplePlants)
                      const SizedBox(height: AppSpacing.xs),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: count,
                        physics: hasMultiplePlants
                            ? null
                            : const NeverScrollableScrollPhysics(),
                        onPageChanged: (page) {
                          setState(() => _currentPage = page);
                        },
                        itemBuilder: (context, index) {
                          final plant = widget.plants[index];
                          return PlantCard(
                            key: ValueKey('${plant.id}-$_currentPage'),
                            plant: plant,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _selectPage(int page) {
    _pageController.jumpToPage(page);
  }
}
