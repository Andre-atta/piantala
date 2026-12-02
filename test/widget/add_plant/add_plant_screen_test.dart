import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/piantala_theme.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/providers/room_providers.dart';
import 'package:piantala/presentation/providers/species_search_providers.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_screen.dart';
import 'package:piantala/presentation/widgets/common/paper_text_field.dart';

const _goldenKey = ValueKey<String>('add-plant-species-golden');

final _species = <Map<String, dynamic>>[
  {
    'pid': 'pothos',
    'common_name': 'Pothos',
    'scientific_name': 'Epipremnum aureum',
  },
  {
    'pid': 'pothos-neon',
    'common_name': 'Pothos neon',
    'scientific_name': 'Epipremnum aureum ‘Neon’',
  },
  {
    'pid': 'marble-queen',
    'common_name': 'Pothos',
    'scientific_name': 'Epipremnum aureum ‘Marble Queen’',
  },
  {
    'pid': 'scindapsus',
    'common_name': 'Scindapsus pictus',
    'scientific_name': 'Scindapsus pictus',
  },
];

({Widget widget, GoRouter router}) _app({
  double textScale = 1,
  bool searchError = false,
  List<Map<String, dynamic>>? speciesResults,
}) {
  final router = GoRouter(
    initialLocation: '/add',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) =>
            const Scaffold(body: Text('Previous page')),
        routes: [
          GoRoute(
            path: 'add',
            builder: (context, state) => const AddPlantScreen(),
          ),
        ],
      ),
    ],
  );
  return (
    router: router,
    widget: ProviderScope(
      overrides: [
        speciesSearchProvider.overrideWith(
          () => _FakeSpeciesSearch(
            errorOnSearch: searchError,
            results: speciesResults ?? _species,
          ),
        ),
        roomsProvider.overrideWith((ref) => Stream.value([])),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        locale: const Locale('it'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          extensions: const <ThemeExtension<dynamic>>[PiantalaTheme.standard],
        ),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: RepaintBoundary(key: _goldenKey, child: child),
        ),
      ),
    ),
  );
}

class _FakeSpeciesSearch extends SpeciesSearch {
  _FakeSpeciesSearch({required this.errorOnSearch, required this.results});

  final bool errorOnSearch;
  final List<Map<String, dynamic>> results;

  @override
  AsyncValue<List<Map<String, dynamic>>> build() => const AsyncValue.data([]);

  @override
  void search(String query) {
    if (query.isEmpty) {
      state = const AsyncValue.data([]);
    } else if (errorOnSearch) {
      state = AsyncValue.error(StateError('offline'), StackTrace.current);
    } else {
      state = AsyncValue.data(results);
    }
  }
}

void _setPhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final fontManifest =
        jsonDecode(await rootBundle.loadString('FontManifest.json'))
            as List<dynamic>;
    for (final entry in fontManifest.cast<Map<String, dynamic>>()) {
      final loader = FontLoader(entry['family'] as String);
      for (final font
          in (entry['fonts'] as List<dynamic>).cast<Map<String, dynamic>>()) {
        loader.addFont(rootBundle.load(font['asset'] as String));
      }
      await loader.load();
    }
  });

  testWidgets('renders empty species step reference golden', (tester) async {
    _setPhoneViewport(tester);
    final app = _app();
    addTearDown(app.router.dispose);

    await tester.pumpWidget(app.widget);
    await tester.pumpAndSettle();

    expect(find.text('che pianta è?'), findsOneWidget);
    expect(find.text('SPECIE'), findsNWidgets(2));
    expect(find.text('POSTO'), findsOneWidget);
    expect(find.text('FOTO'), findsOneWidget);
    expect(find.byType(PaperTextField), findsOneWidget);
    expect(find.byKey(const ValueKey('add-plant-close')), findsNothing);
    expect(
      tester.getSize(find.byKey(const ValueKey('add-plant-back'))).height,
      greaterThanOrEqualTo(48),
    );
    expect(
      tester.getSize(find.byKey(const ValueKey('add-plant-next'))).height,
      greaterThanOrEqualTo(48),
    );
    final title = tester.widget<Text>(
      find.byKey(const ValueKey('add-plant-species-title')),
    );
    expect(title.style!.fontSize, 24);
    expect(title.style!.height, 30 / 24);
    expect(tester.takeException(), isNull);
    await expectLater(
      find.byKey(_goldenKey),
      matchesGoldenFile('goldens/add_plant_species_empty.png'),
    );
  });

  testWidgets('renders species search results reference golden', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    final app = _app();
    addTearDown(app.router.dispose);

    await tester.pumpWidget(app.widget);
    await tester.enterText(
      find.byKey(const ValueKey('add-plant-species-search')),
      'pot',
    );
    await tester.pumpAndSettle();

    expect(find.text('Pothos'), findsNWidgets(2));
    expect(find.text('Pothos neon'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('add-plant-search-clear')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await expectLater(
      find.byKey(_goldenKey),
      matchesGoldenFile('goldens/add_plant_species_results.png'),
    );
  });

  testWidgets('formats OPB names and suppresses duplicate common names', (
    tester,
  ) async {
    final app = _app(
      speciesResults: [
        {
          'pid': 'monstera',
          'common_name': 'monstera deliciosa',
          'scientific_name': 'Monstera Deliciosa',
        },
        {
          'pid': 'pothos',
          'common_name': 'pothos neon',
          'scientific_name': 'Epipremnum aureum',
        },
      ],
    );
    addTearDown(app.router.dispose);

    await tester.pumpWidget(app.widget);
    await tester.enterText(
      find.byKey(const ValueKey('add-plant-species-search')),
      'plant',
    );
    await tester.pumpAndSettle();

    expect(find.text('Monstera Deliciosa'), findsOneWidget);
    expect(find.text('monstera deliciosa'), findsNothing);
    expect(find.text('Pothos neon'), findsOneWidget);
    expect(find.text('Epipremnum aureum'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows inline validation rather than a SnackBar', (tester) async {
    final app = _app();
    addTearDown(app.router.dispose);

    await tester.pumpWidget(app.widget);
    await tester.tap(find.byKey(const ValueKey('add-plant-next')));
    await tester.pumpAndSettle();

    expect(
      find.text("Seleziona una specie o scegli l'inserimento manuale."),
      findsOneWidget,
    );
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('manual entry requires a name and clears validation as it is '
      'typed', (tester) async {
    final app = _app();
    addTearDown(app.router.dispose);

    await tester.pumpWidget(app.widget);
    expect(find.text('Non la trovo: inserimento manuale'), findsOneWidget);
    expect(
      tester.getSize(find.byKey(const ValueKey('add-plant-manual-checkbox'))),
      const Size(32, 32),
    );
    await tester.tap(find.text('Non la trovo: inserimento manuale'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('add-plant-manual-name')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('add-plant-next')));
    await tester.pumpAndSettle();
    expect(find.text('Inserisci un nome per la pianta.'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('add-plant-manual-name')),
      'Monstera',
    );
    await tester.pumpAndSettle();
    expect(find.text('Inserisci un nome per la pianta.'), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows search errors inline and refreshes on new input', (
    tester,
  ) async {
    final app = _app(searchError: true);
    addTearDown(app.router.dispose);

    await tester.pumpWidget(app.widget);
    await tester.enterText(
      find.byKey(const ValueKey('add-plant-species-search')),
      'pot',
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Non è stato possibile cercare le specie: Bad state: offline'),
      findsOneWidget,
    );
    expect(find.byType(SnackBar), findsNothing);
    await tester.enterText(
      find.byKey(const ValueKey('add-plant-species-search')),
      'plan',
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Non è stato possibile cercare le specie: Bad state: offline'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('fits at text scale 1.5 and with keyboard visible', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    tester.view.viewInsets = const FakeViewPadding(bottom: 320);
    addTearDown(tester.view.resetViewInsets);
    final app = _app(textScale: 1.5);
    addTearDown(app.router.dispose);

    await tester.pumpWidget(app.widget);
    await tester.tap(find.byKey(const ValueKey('add-plant-species-search')));
    await tester.enterText(
      find.byKey(const ValueKey('add-plant-species-search')),
      'pothos',
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('selecting a search result enables moving to Place', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    final app = _app();
    addTearDown(app.router.dispose);

    await tester.pumpWidget(app.widget);
    await tester.enterText(
      find.byKey(const ValueKey('add-plant-species-search')),
      'pot',
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.byKey(const ValueKey('add-plant-species-result-pothos-neon')),
    );
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('add-plant-species-result-pothos-neon')),
      findsNothing,
    );
    expect(
      tester
          .widget<TextField>(
            find.byKey(const ValueKey('add-plant-species-search')),
          )
          .controller!
          .text,
      'Pothos neon',
    );
    expect(find.byKey(const ValueKey('add-plant-custom-name')), findsOneWidget);

    await expectLater(
      find.byKey(_goldenKey),
      matchesGoldenFile('goldens/add_plant_species_selected.png'),
    );

    await tester.tap(find.byKey(const ValueKey('add-plant-search-clear')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('add-plant-species-result-pothos-neon')),
      findsNothing,
    );
    await tester.enterText(
      find.byKey(const ValueKey('add-plant-species-search')),
      'pot',
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('add-plant-species-result-pothos-neon')),
    );

    await tester.tap(find.byKey(const ValueKey('add-plant-next')));
    await tester.pumpAndSettle();

    expect(find.text('Dove sta?'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('custom plant name is optional after selecting a species', (
    tester,
  ) async {
    final app = _app();
    addTearDown(app.router.dispose);

    await tester.pumpWidget(app.widget);
    await tester.enterText(
      find.byKey(const ValueKey('add-plant-species-search')),
      'pot',
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('add-plant-species-result-pothos-neon')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('add-plant-next')));
    await tester.pumpAndSettle();

    expect(find.text('Dove sta?'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('back button closes the species flow without a SnackBar', (
    tester,
  ) async {
    final app = _app();
    addTearDown(app.router.dispose);
    await tester.pumpWidget(app.widget);

    await tester.tap(find.byKey(const ValueKey('add-plant-back')));
    await tester.pumpAndSettle();

    expect(find.text('Previous page'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('close button is available after leaving the species step', (
    tester,
  ) async {
    final app = _app();
    addTearDown(app.router.dispose);
    await tester.pumpWidget(app.widget);
    await tester.tap(find.text('Non la trovo: inserimento manuale'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('add-plant-manual-name')),
      'Monstera',
    );
    await tester.tap(find.byKey(const ValueKey('add-plant-next')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('add-plant-close')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('add-plant-close')));
    await tester.pumpAndSettle();
    expect(find.text('Previous page'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
