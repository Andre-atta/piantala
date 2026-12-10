import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/core/theme/piantala_theme.dart';
import 'package:piantala/domain/entities/plant_entity.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/providers/species_search_providers.dart';
import 'package:piantala/presentation/screens/plant_detail/plant_detail_metrics.dart';
import 'package:piantala/presentation/screens/plant_detail/widgets/edit_plant_dialog.dart';
import 'package:piantala/presentation/widgets/common/paper_depth.dart';
import 'package:piantala/presentation/widgets/common/paper_text_link.dart';
import 'package:piantala/presentation/widgets/common/sketch_paper_painter.dart';

class PlantCardBack extends ConsumerWidget {
  const PlantCardBack({
    required this.plant,
    required this.speciesDetails,
    required this.onFlip,
    super.key,
  });

  static final Future<List<Map<String, dynamic>>> _curatedSpecies =
      _loadCuratedSpecies();

  final PlantEntity plant;
  final AsyncValue<Map<String, dynamic>>? speciesDetails;
  final VoidCallback onFlip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _curatedSpecies,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _card(context, unavailable: true);
        }
        if (!snapshot.hasData) {
          return _card(
            context,
            message: AppLocalizations.of(context)!.commonLoading,
            loading: true,
          );
        }

        final curated = _findCuratedSpecies(snapshot.data!);
        final details = speciesDetails?.asData?.value;
        if (speciesDetails?.hasError ?? false) {
          return _card(
            context,
            message: AppLocalizations.of(context)!.plantCardDataError,
            unavailable: true,
            onRetry: _retry(ref),
          );
        }
        if (speciesDetails?.isLoading ?? false) {
          return _card(
            context,
            curated: curated,
            message: AppLocalizations.of(context)!.commonLoading,
            loading: true,
          );
        }
        return _card(context, curated: curated, details: details);
      },
    );
  }

  VoidCallback? _retry(WidgetRef ref) {
    final apiId = plant.speciesApiId?.trim();
    if (apiId == null || apiId.isEmpty) return null;
    return () => ref.invalidate(speciesDetailsProvider(apiId));
  }

  static Future<List<Map<String, dynamic>>> _loadCuratedSpecies() async {
    final contents = await rootBundle.loadString(
      'assets/data/species_curated.json',
    );
    final decoded = jsonDecode(contents) as List<dynamic>;
    return decoded
        .map((record) => Map<String, dynamic>.from(record as Map))
        .toList();
  }

  Map<String, dynamic>? _findCuratedSpecies(
    List<Map<String, dynamic>> records,
  ) {
    final ids = {
      plant.speciesApiId?.trim().toLowerCase(),
      plant.speciesScientificName?.trim().toLowerCase(),
    }..removeWhere((id) => id == null || id.isEmpty);
    for (final record in records) {
      final recordIds = {
        (record['pid'] as String?)?.trim().toLowerCase(),
        (record['scientificName'] as String?)?.trim().toLowerCase(),
      };
      if (recordIds.any(ids.contains)) return record;
    }
    return null;
  }

  Widget _card(
    BuildContext context, {
    Map<String, dynamic>? curated,
    Map<String, dynamic>? details,
    String? message,
    bool loading = false,
    bool unavailable = false,
    VoidCallback? onRetry,
  }) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;
    final scientificName =
        _nonEmpty(details?['scientific_name'] as String?) ??
        _nonEmpty(plant.speciesScientificName);
    final title =
        _nonEmpty(plant.speciesCommonName) ??
        _nonEmpty(scientificName) ??
        l10n.plantDetailPlantFallback;

    return SizedBox(
      width: PlantDetailMetrics.cardWidth,
      height: PlantDetailMetrics.cardBackHeight,
      child: CustomPaint(
        painter: SketchPaperBorderPainter(
          fillColor: theme.paper,
          inkColor: theme.ink,
          seed: 10,
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 6,
              top: 6,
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
            Positioned(
              right: 6,
              top: 6,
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
            Positioned(
              top: 15,
              left: 54,
              right: 54,
              child: Text(
                l10n.plantCardBackHeading,
                textAlign: TextAlign.center,
                style: theme.h2.copyWith(fontSize: 17, color: theme.ink),
              ),
            ),
            Positioned(
              top: PlantDetailMetrics.backTitleTop,
              left: 38,
              right: 38,
              height:
                  PlantDetailMetrics.backTitleFontSize *
                  PlantDetailMetrics.backTitleLineHeight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: theme.h1.copyWith(
                    fontSize: PlantDetailMetrics.backTitleFontSize,
                    height: PlantDetailMetrics.backTitleLineHeight,
                    color: theme.deepGreen,
                  ),
                ),
              ),
            ),
            if (scientificName != null)
              Positioned(
                top:
                    PlantDetailMetrics.backTitleTop +
                    PlantDetailMetrics.backTitleFontSize *
                        PlantDetailMetrics.backTitleLineHeight,
                left: 25,
                right: 25,
                child: Text(
                  scientificName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: theme.body.copyWith(color: theme.deepGreen),
                ),
              ),
            Positioned(
              top: 122,
              left: 20,
              right: 20,
              child: Column(
                children: [
                  Container(height: 2, color: theme.ink),
                  const SizedBox(height: 3),
                  Container(height: 1, color: theme.ink),
                ],
              ),
            ),
            if (message != null)
              Positioned(
                top: 145,
                left: 24,
                right: 24,
                bottom: 86,
                child: Center(
                  child: loading
                      ? CircularProgressIndicator(color: theme.deepGreen)
                      : Text(
                          message,
                          textAlign: TextAlign.center,
                          style: theme.body.copyWith(color: theme.softInk),
                        ),
                ),
              )
            else
              Positioned(
                top: 145,
                left: 20,
                right: 20,
                bottom: 82,
                child: Column(
                  children: [
                    SizedBox(
                      height: 218,
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: _topCell(
                                    context,
                                    number: '01',
                                    icon: Icons.wb_sunny_outlined,
                                    title: l10n.plantCardLight,
                                    child: _lightContent(context, details),
                                  ),
                                ),
                                _verticalRule(theme),
                                Expanded(
                                  child: _topCell(
                                    context,
                                    number: '02',
                                    icon: Icons.water_drop_outlined,
                                    title: l10n.plantCardWater,
                                    child: _waterContent(
                                      context,
                                      details,
                                      unavailable: unavailable,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          _horizontalRule(theme),
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: _topCell(
                                    context,
                                    number: '03',
                                    icon: Icons.water_drop_outlined,
                                    title: l10n.plantCardHumidity,
                                    child: _humidityContent(context, details),
                                  ),
                                ),
                                _verticalRule(theme),
                                Expanded(
                                  child: _topCell(
                                    context,
                                    number: '04',
                                    icon: Icons.thermostat_outlined,
                                    title: l10n.plantCardTemperature,
                                    child: _temperatureContent(
                                      context,
                                      details,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    _horizontalRule(theme),
                    Expanded(
                      child: _fullRow(
                        context,
                        number: '05',
                        icon: Icons.notes,
                        title: l10n.plantCardSoil,
                        value: _curatedValue(context, curated, 'soilIt'),
                      ),
                    ),
                    _horizontalRule(theme),
                    Expanded(
                      child: _fullRow(
                        context,
                        number: '06',
                        icon: Icons.eco_outlined,
                        title: l10n.plantCardFertilizer,
                        value: _curatedValue(context, curated, 'fertilizingIt'),
                      ),
                    ),
                    _horizontalRule(theme),
                    Expanded(
                      child: _fullRow(
                        context,
                        number: '07',
                        icon: Icons.content_cut,
                        title: l10n.plantCardPruning,
                        value: _curatedValue(context, curated, 'pruningIt'),
                      ),
                    ),
                    _horizontalRule(theme),
                    Expanded(
                      child: _fullRow(
                        context,
                        number: '08',
                        icon: Icons.warning_amber_outlined,
                        title: l10n.plantCardToxicity,
                        value: _toxicityText(context, curated),
                      ),
                    ),
                  ],
                ),
              ),
            Positioned(
              left: 24,
              right: 24,
              bottom: 12,
              child: Text(
                plant.speciesApiId?.trim().isNotEmpty ?? false
                    ? l10n.plantCardAttributionOpb(title)
                    : l10n.plantCardAttributionCurated(title),
                style: theme.body.copyWith(
                  fontSize: 11,
                  height: 16 / 11,
                  color: theme.softInk,
                ),
              ),
            ),
            if (onRetry != null)
              Positioned(
                top: 127,
                right: 24,
                child: _retryAffordance(context, onRetry),
              ),
            Positioned(
              right: 24,
              bottom: 52,
              child: PaperTextLink(
                label: l10n.plantCardFlipToFront,
                semanticsLabel: l10n.plantCardFlipSemantics,
                onPressed: onFlip,
                trailing: Icon(
                  Icons.arrow_back,
                  size: AppSizes.iconSm,
                  color: theme.deepGreen,
                ),
              ),
            ),
            if (plant.speciesApiId?.trim().isNotEmpty ?? false)
              _encyclopediaRibbon(context),
          ],
        ),
      ),
    );
  }

  Widget _topCell(
    BuildContext context, {
    required String number,
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    final theme = context.piantala;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                number,
                style: theme.label.copyWith(fontSize: 11, color: theme.softInk),
              ),
              const SizedBox(width: 4),
              Icon(icon, size: 18, color: theme.deepGreen),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: theme.label.copyWith(
                    fontSize: 11,
                    letterSpacing: 1.4,
                    color: theme.deepGreen,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Expanded(child: child),
        ],
      ),
    );
  }

  Widget _fullRow(
    BuildContext context, {
    required String number,
    required IconData icon,
    required String title,
    required Widget value,
  }) {
    final theme = context.piantala;
    return Row(
      children: [
        SizedBox(
          width: 84,
          child: Padding(
            padding: const EdgeInsets.only(left: 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      number,
                      style: theme.label.copyWith(
                        fontSize: 11,
                        color: theme.softInk,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Icon(icon, size: 17, color: theme.deepGreen),
                  ],
                ),
                Text(
                  title.toUpperCase(),
                  maxLines: 2,
                  style: theme.label.copyWith(
                    fontSize: 11,
                    letterSpacing: 1.2,
                    color: theme.deepGreen,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(child: value),
      ],
    );
  }

  Widget _lightContent(BuildContext context, Map<String, dynamic>? details) {
    final minLux = _number(details?['lightLuxMin']);
    final maxLux = _number(details?['lightLuxMax']);
    if (minLux == null) return _unavailable(context);
    final l10n = AppLocalizations.of(context)!;
    final label = switch (minLux) {
      < 1000 => l10n.plantCardLightLow,
      < 3000 => l10n.plantCardLightMedium,
      < 10000 => l10n.plantCardLightBright,
      _ => l10n.plantCardLightDirect,
    };
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: _valueStyle(context)),
        if (maxLux != null) ...[
          Text(
            '${_formatNumber(minLux, locale)}–${_formatNumber(maxLux, locale)} lux',
            style: _bodyStyle(context),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 14,
            child: CustomPaint(
              painter: _RangeBarPainter(
                trackColor: context.piantala.meterTrack,
                rangeColor: context.piantala.leafGreen,
                start: minLux / 20000,
                end: maxLux / 20000,
                inkColor: context.piantala.ink,
                showDots: false,
              ),
              child: const SizedBox.expand(),
            ),
          ),
        ],
      ],
    );
  }

  Widget _waterContent(
    BuildContext context,
    Map<String, dynamic>? details, {
    required bool unavailable,
  }) {
    final l10n = AppLocalizations.of(context)!;
    if (unavailable) return _unavailable(context);
    if (plant.cultivationMethod == 'hydro') {
      return Text(l10n.plantCardHydroWater, style: _bodyStyle(context));
    }
    final moisture = _number(details?['soilMoistMin']);
    if (moisture == null) return _unavailable(context);
    final label = switch (moisture) {
      < 15 => l10n.plantCardWaterLow,
      <= 30 => l10n.plantCardWaterModerate,
      _ => l10n.plantCardWaterAbundant,
    };
    final phrase = switch (moisture) {
      < 15 => l10n.plantCardWaterLowAdvice,
      <= 30 => l10n.plantCardWaterModerateAdvice,
      _ => l10n.plantCardWaterAbundantAdvice,
    };
    final filledDrops = switch (moisture) {
      < 15 => 1,
      <= 30 => 2,
      _ => 3,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _valueStyle(context, size: 16),
              ),
            ),
            const SizedBox(width: 3),
            for (var index = 0; index < 3; index++)
              Padding(
                padding: const EdgeInsets.only(left: 2),
                child: _DropIndicator(
                  filled: index < filledDrops,
                  color: context.piantala.deepGreen,
                ),
              ),
          ],
        ),
        const SizedBox(height: 3),
        Expanded(child: Text(phrase, style: _bodyStyle(context, size: 11.5))),
      ],
    );
  }

  Widget _humidityContent(BuildContext context, Map<String, dynamic>? details) {
    final l10n = AppLocalizations.of(context)!;
    final humidity = details?['humidityRequirement'] as String?;
    final label = switch (humidity) {
      'low' => l10n.plantCardHumidityLow,
      'high' => l10n.plantCardHumidityHigh,
      'medium' || null => null,
      _ => null,
    };
    if (label == null) return _unavailable(context);
    final advice = switch (humidity) {
      'low' => l10n.plantCardHumidityLowAdvice,
      'high' => l10n.plantCardHumidityHighAdvice,
      _ => l10n.plantCardHumidityMediumAdvice,
    };
    final activeSegment = humidity == 'low' ? 0 : 2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: _valueStyle(context)),
        const SizedBox(height: 4),
        SizedBox(
          height: 10,
          child: CustomPaint(
            painter: _SegmentBarPainter(
              trackColor: context.piantala.meterTrack,
              activeColor: context.piantala.leafGreen,
              activeSegment: activeSegment,
            ),
            child: const SizedBox.expand(),
          ),
        ),
        const SizedBox(height: 3),
        Expanded(child: Text(advice, style: _bodyStyle(context, size: 11.5))),
      ],
    );
  }

  Widget _temperatureContent(
    BuildContext context,
    Map<String, dynamic>? details,
  ) {
    final minTemperature = _number(details?['temperatureMin']);
    final maxTemperature = _number(details?['temperatureMax']);
    if (minTemperature == null || maxTemperature == null) {
      return _unavailable(context);
    }
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$minTemperature–$maxTemperature °C',
          style: _valueStyle(context, size: 16),
        ),
        Text(
          l10n.plantCardTemperatureRange,
          style: _bodyStyle(context, size: 12),
        ),
        const Spacer(),
        SizedBox(
          height: 14,
          child: CustomPaint(
            painter: _RangeBarPainter(
              trackColor: context.piantala.meterTrack,
              rangeColor: context.piantala.terracotta,
              start: minTemperature / 40,
              end: maxTemperature / 40,
              inkColor: context.piantala.ink,
              showDots: true,
            ),
            child: const SizedBox.expand(),
          ),
        ),
      ],
    );
  }

  Widget _unavailable(BuildContext context) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;
    return CustomPaint(
      painter: _DashedBorderPainter(color: theme.ink.withValues(alpha: 0.55)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        child: Center(
          child: Text(
            l10n.plantCardUnavailable,
            style: theme.body.copyWith(
              fontSize: 12.5,
              height: 17 / 12.5,
              color: theme.softInk,
            ),
          ),
        ),
      ),
    );
  }

  Widget _toxicityText(BuildContext context, Map<String, dynamic>? curated) {
    final toxicity = curated?['toxicity'];
    if (toxicity is! Map<String, dynamic>) return _unavailable(context);
    final source = _nonEmpty(toxicity['source'] as String?);
    final pets = toxicity['pets'] as bool?;
    final humans = toxicity['humans'] as bool?;
    if (source == null || (pets == null && humans == null)) {
      return _unavailable(context);
    }
    final l10n = AppLocalizations.of(context)!;
    final statements = <String>[];
    if (pets == true) {
      statements.add(l10n.plantCardToxicPets);
      if (humans == true) statements.add(l10n.plantCardToxicHumans);
    } else if (pets == false && humans == false) {
      statements.add(l10n.plantCardToxicNone);
    } else {
      return _unavailable(context);
    }
    statements.add(l10n.plantCardVetCaution);
    return Text(statements.join(' '), style: _bodyStyle(context));
  }

  Widget _encyclopediaRibbon(BuildContext context) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;
    return Positioned(
      right: 18,
      bottom: -48,
      child: Semantics(
        button: true,
        label: l10n.plantCardSeeEncyclopedia,
        onTap: () => context.push('/encyclopedia/${plant.speciesApiId}'),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => context.push('/encyclopedia/${plant.speciesApiId}'),
          child: ExcludeSemantics(
            child: SizedBox(
              width: 250,
              height: 62,
              child: Stack(
                children: [
                  Positioned(
                    right: 0,
                    top: 0,
                    width: 48,
                    height: 62,
                    child: CustomPaint(
                      painter: _BookmarkPainter(
                        fillColor: theme.deepGreen,
                        inkColor: theme.ink,
                      ),
                      child: Icon(
                        Icons.menu_book_outlined,
                        color: theme.cream,
                        size: 25,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 54,
                    top: 13,
                    child: Text(
                      l10n.plantCardSeeEncyclopedia,
                      textAlign: TextAlign.right,
                      style: theme.h2.copyWith(fontSize: 16, color: theme.ink),
                    ),
                  ),
                  Positioned(
                    left: 116,
                    top: 30,
                    width: 100,
                    height: 30,
                    child: CustomPaint(
                      painter: _EncyclopediaArrowPainter(theme.deepGreen),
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

  Widget _verticalRule(PiantalaTheme theme) => SizedBox(
    width: 1,
    height: double.infinity,
    child: ColoredBox(color: theme.ink.withValues(alpha: 0.35)),
  );

  Widget _horizontalRule(PiantalaTheme theme) =>
      Container(height: 1, color: theme.ink.withValues(alpha: 0.35));

  Widget _retryAffordance(BuildContext context, VoidCallback onRetry) {
    final theme = context.piantala;
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      button: true,
      label: l10n.commonButtonRetry,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onRetry,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
          child: Text(
            l10n.commonButtonRetry,
            style: theme.body.copyWith(
              fontSize: 11,
              color: theme.deepGreen,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ),
    );
  }

  TextStyle _valueStyle(BuildContext context, {double size = 17}) => context
      .piantala
      .body
      .copyWith(fontSize: size, color: context.piantala.ink);

  TextStyle _bodyStyle(BuildContext context, {double size = 12.5}) =>
      context.piantala.body.copyWith(
        fontSize: size,
        height: 17 / size,
        color: context.piantala.softInk,
      );

  Widget _curatedValue(
    BuildContext context,
    Map<String, dynamic>? curated,
    String key,
  ) {
    final text = _nonEmpty(curated?[key] as String?);
    return text == null
        ? _unavailable(context)
        : Text(text, style: _bodyStyle(context));
  }

  int? _number(Object? value) => (value as num?)?.toInt();

  String _formatNumber(int value, String locale) =>
      NumberFormat.decimalPattern(locale).format(value);

  String? _nonEmpty(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

class _DropIndicator extends StatelessWidget {
  const _DropIndicator({required this.filled, required this.color});

  final bool filled;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 15,
    height: 19,
    child: CustomPaint(
      painter: _DropPainter(color: color, filled: filled),
    ),
  );
}

class _DropPainter extends CustomPainter {
  const _DropPainter({required this.color, required this.filled});

  final Color color;
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width / 2, 1)
      ..cubicTo(
        size.width * 0.39,
        size.height * 0.28,
        size.width * 0.12,
        size.height * 0.53,
        size.width * 0.12,
        size.height * 0.68,
      )
      ..arcToPoint(
        Offset(size.width * 0.88, size.height * 0.68),
        radius: Radius.circular(size.width * 0.4),
        clockwise: false,
      )
      ..cubicTo(
        size.width * 0.88,
        size.height * 0.53,
        size.width * 0.61,
        size.height * 0.28,
        size.width / 2,
        1,
      )
      ..close();
    final paint = Paint()
      ..color = color
      ..style = filled ? PaintingStyle.fill : PaintingStyle.stroke
      ..strokeWidth = 1.4;
    if (filled) {
      canvas.drawPath(path, paint);
    } else {
      drawDashedPath(canvas, path, paint, dash: 2.2, gap: 1.5);
    }
  }

  @override
  bool shouldRepaint(_DropPainter oldDelegate) =>
      color != oldDelegate.color || filled != oldDelegate.filled;
}

class _RangeBarPainter extends CustomPainter {
  const _RangeBarPainter({
    required this.trackColor,
    required this.rangeColor,
    required this.start,
    required this.end,
    required this.inkColor,
    required this.showDots,
  });

  final Color trackColor;
  final Color rangeColor;
  final double start;
  final double end;
  final Color inkColor;
  final bool showDots;

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;
    final barHeight = math.min(8, size.height * 0.58).toDouble();
    final bar = Rect.fromLTWH(
      0,
      centerY - barHeight / 2,
      size.width,
      barHeight,
    );
    canvas.drawRect(bar, Paint()..color = trackColor);
    final x1 = size.width * start.clamp(0, 1);
    final x2 = size.width * end.clamp(0, 1);
    canvas.drawRect(
      Rect.fromLTRB(x1, bar.top, math.max(x1, x2), bar.bottom),
      Paint()..color = rangeColor,
    );
    final tickPaint = Paint()
      ..color = inkColor
      ..strokeWidth = 1;
    if (showDots) {
      for (final x in [x1, x2]) {
        canvas
          ..drawCircle(Offset(x, centerY), 4, Paint()..color = trackColor)
          ..drawCircle(
            Offset(x, centerY),
            4,
            Paint()
              ..color = inkColor
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1,
          );
      }
    } else {
      canvas
        ..drawLine(Offset(x1, 0), Offset(x1, size.height), tickPaint)
        ..drawLine(Offset(x2, 0), Offset(x2, size.height), tickPaint);
    }
  }

  @override
  bool shouldRepaint(_RangeBarPainter oldDelegate) =>
      trackColor != oldDelegate.trackColor ||
      rangeColor != oldDelegate.rangeColor ||
      start != oldDelegate.start ||
      end != oldDelegate.end ||
      inkColor != oldDelegate.inkColor ||
      showDots != oldDelegate.showDots;
}

class _SegmentBarPainter extends CustomPainter {
  const _SegmentBarPainter({
    required this.trackColor,
    required this.activeColor,
    required this.activeSegment,
  });

  final Color trackColor;
  final Color activeColor;
  final int activeSegment;

  @override
  void paint(Canvas canvas, Size size) {
    final segmentWidth = size.width / 3;
    for (var index = 0; index < 3; index++) {
      canvas.drawRect(
        Rect.fromLTWH(
          index * segmentWidth + (index == 0 ? 0 : 1),
          0,
          segmentWidth - 1,
          size.height,
        ),
        Paint()..color = index == activeSegment ? activeColor : trackColor,
      );
    }
  }

  @override
  bool shouldRepaint(_SegmentBarPainter oldDelegate) =>
      trackColor != oldDelegate.trackColor ||
      activeColor != oldDelegate.activeColor ||
      activeSegment != oldDelegate.activeSegment;
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..addRect(Offset.zero & size);
    drawDashedPath(
      canvas,
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
      dash: 4,
      gap: 3,
    );
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) =>
      color != oldDelegate.color;
}

class _BookmarkPainter extends CustomPainter {
  const _BookmarkPainter({required this.fillColor, required this.inkColor});

  final Color fillColor;
  final Color inkColor;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(1, 0)
      ..lineTo(size.width - 1, 0)
      ..lineTo(size.width - 1, size.height)
      ..lineTo(size.width / 2, size.height - 11)
      ..lineTo(1, size.height)
      ..close();
    canvas
      ..drawPath(path, Paint()..color = fillColor)
      ..drawPath(
        path,
        Paint()
          ..color = inkColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
  }

  @override
  bool shouldRepaint(_BookmarkPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor || inkColor != oldDelegate.inkColor;
}

class _EncyclopediaArrowPainter extends CustomPainter {
  const _EncyclopediaArrowPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final end = Offset(size.width - 6, size.height - 5);
    final path = Path()
      ..moveTo(4, 3)
      ..quadraticBezierTo(size.width * 0.82, 0, end.dx, end.dy)
      ..moveTo(end.dx - 7, end.dy - 1)
      ..lineTo(end.dx, end.dy)
      ..lineTo(end.dx - 3, end.dy - 7);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_EncyclopediaArrowPainter oldDelegate) =>
      color != oldDelegate.color;
}
