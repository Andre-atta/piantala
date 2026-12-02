import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/piantala_theme.dart';
import 'package:piantala/domain/entities/room_entity.dart';
import 'package:piantala/domain/entities/user_entity.dart';
import 'package:piantala/domain/repositories/i_room_repository.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/providers/auth_providers.dart';
import 'package:piantala/presentation/providers/room_providers.dart';
import 'package:piantala/presentation/providers/species_search_providers.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_screen.dart';
import 'package:piantala/presentation/widgets/common/grid_photo_backdrop.dart';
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
  List<RoomEntity> rooms = const [],
  Stream<List<RoomEntity>>? roomsStream,
  IRoomRepository? roomRepository,
  UserEntity? currentUser,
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
        roomsProvider.overrideWith((ref) => roomsStream ?? Stream.value(rooms)),
        roomRepositoryProvider.overrideWith(
          (ref) => roomRepository ?? _FakeRoomRepository(),
        ),
        currentUserProvider.overrideWith((ref) => currentUser),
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

class _FakeRoomRepository implements IRoomRepository {
  final addedRooms = <RoomEntity>[];

  @override
  Future<void> addRoom(RoomEntity room) async => addedRooms.add(room);

  @override
  Future<void> deleteRoom(String roomId) async {}

  @override
  Future<void> updateRoom(RoomEntity room) async {}

  @override
  Stream<List<RoomEntity>> watchRooms() => Stream.value(addedRooms);
}

Future<void> _openPlaceStep(WidgetTester tester) async {
  final manualToggle = find.byKey(const ValueKey('add-plant-manual-checkbox'));
  await tester.ensureVisible(manualToggle);
  await tester.tap(manualToggle);
  await tester.pumpAndSettle();
  await tester.ensureVisible(
    find.byKey(const ValueKey('add-plant-manual-name')),
  );
  await tester.enterText(
    find.byKey(const ValueKey('add-plant-manual-name')),
    'Monstera',
  );
  await tester.tap(find.byKey(const ValueKey('add-plant-next')));
  await tester.pumpAndSettle();
}

Future<void> _openPhotoStep(WidgetTester tester) async {
  await _openPlaceStep(tester);
  await tester.tap(find.byKey(const ValueKey('add-plant-room-bedroom')));
  await tester.tap(find.byKey(const ValueKey('add-plant-next')));
  await tester.pumpAndSettle();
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

    expect(find.text('dove sta?'), findsOneWidget);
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

    expect(find.text('dove sta?'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows empty rooms with quick creation and paper controls', (
    tester,
  ) async {
    final app = _app();
    addTearDown(app.router.dispose);
    await tester.pumpWidget(app.widget);
    await _openPlaceStep(tester);

    expect(find.text('dove sta?'), findsOneWidget);
    expect(find.text('Nessuna stanza'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('add-plant-create-default-room')),
      findsOneWidget,
    );
    expect(find.text('+ NUOVA STANZA'), findsOneWidget);
    expect(find.text('come la coltivi?'), findsOneWidget);
    expect(find.byType(SegmentedButton<String>), findsNothing);
    expect(find.byType(DropdownButtonFormField<String>), findsNothing);
    await tester.tap(find.byKey(const ValueKey('add-plant-next')));
    await tester.pumpAndSettle();
    expect(find.text('Seleziona una stanza per continuare.'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('room loading errors are shown inline without a SnackBar', (
    tester,
  ) async {
    final app = _app(
      roomsStream: Stream<List<RoomEntity>>.error(StateError('offline')),
    );
    addTearDown(app.router.dispose);
    await tester.pumpWidget(app.widget);
    await _openPlaceStep(tester);

    expect(
      find.text('Non è stato possibile caricare le stanze: Bad state: offline'),
      findsOneWidget,
    );
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('new-room link opens the existing paper room dialog', (
    tester,
  ) async {
    final app = _app(
      rooms: [
        RoomEntity(
          id: 'bedroom',
          userId: 'test',
          name: 'Camera',
          exposure: 'S',
          createdAt: DateTime.utc(2025),
        ),
      ],
    );
    addTearDown(app.router.dispose);
    await tester.pumpWidget(app.widget);
    await _openPlaceStep(tester);
    await tester.tap(find.text('+ NUOVA STANZA'));
    await tester.pumpAndSettle();

    expect(find.text('Nuova stanza'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'renders room selection reference golden and toggles cultivation',
    (tester) async {
      _setPhoneViewport(tester);
      final app = _app(
        rooms: [
          RoomEntity(
            id: 'bedroom',
            userId: 'test',
            name: 'Camera',
            exposure: 'S',
            createdAt: DateTime.utc(2025),
          ),
          RoomEntity(
            id: 'bathroom',
            userId: 'test',
            name: 'Bagno',
            exposure: 'UNKNOWN',
            createdAt: DateTime.utc(2025),
          ),
        ],
      );
      addTearDown(app.router.dispose);
      await tester.pumpWidget(app.widget);
      await _openPlaceStep(tester);

      expect(find.text('Esposizione: Sud'), findsOneWidget);
      expect(find.text('Esposizione: Sconosciuta'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(_goldenKey),
        matchesGoldenFile('goldens/add_plant_place.png'),
      );

      final semantics = tester.ensureSemantics();
      await tester.tap(find.byKey(const ValueKey('add-plant-room-bathroom')));
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(
          find.byKey(const ValueKey('add-plant-room-bathroom')),
        ),
        matchesSemantics(
          label: 'Bagno, Esposizione: Sconosciuta',
          hasCheckedState: true,
          isChecked: true,
          isInMutuallyExclusiveGroup: true,
          hasTapAction: true,
        ),
      );
      await tester.tap(
        find.byKey(const ValueKey('add-plant-cultivation-hydro')),
      );
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(
          find.byKey(const ValueKey('add-plant-cultivation-hydro')),
        ),
        matchesSemantics(
          label: 'Idrocoltura',
          hasCheckedState: true,
          isChecked: true,
          isInMutuallyExclusiveGroup: true,
          hasTapAction: true,
        ),
      );
      expect(tester.takeException(), isNull);
      semantics.dispose();
    },
  );

  testWidgets('renders the empty photo step reference golden', (tester) async {
    _setPhoneViewport(tester);
    final app = _app(
      rooms: [
        RoomEntity(
          id: 'bedroom',
          userId: 'test',
          name: 'Camera',
          exposure: 'S',
          createdAt: DateTime.utc(2025),
        ),
      ],
    );
    addTearDown(app.router.dispose);
    await tester.pumpWidget(app.widget);
    await _openPhotoStep(tester);

    expect(find.text('una foto di Monstera'), findsOneWidget);
    expect(find.byType(GridPhotoBackdrop), findsOneWidget);
    expect(find.text('nessuna foto (facoltativa)'), findsOneWidget);
    expect(
      find.text(
        'Scatta con vaso e pianta interi: diventerà la sua scheda.',
      ),
      findsOneWidget,
    );
    final guidance = tester.widget<Text>(
      find.byKey(const ValueKey('add-plant-photo-guidance')),
    );
    expect(guidance.maxLines, isNull);
    expect(guidance.softWrap, isTrue);
    expect(
      tester.getSize(find.byKey(const ValueKey('add-plant-photo-gallery'))),
      const Size(132, 48),
    );
    expect(
      tester.getSize(find.byKey(const ValueKey('add-plant-photo-camera'))),
      const Size(132, 48),
    );
    final semantics = tester.ensureSemantics();
    expect(
      tester.getSemantics(
        find.byKey(const ValueKey('add-plant-photo-gallery')),
      ),
      matchesSemantics(
        label: 'Scegli una foto dalla galleria',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(find.byKey(const ValueKey('add-plant-photo-camera'))),
      matchesSemantics(
        label: 'Scatta una foto della pianta',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    semantics.dispose();
    expect(tester.takeException(), isNull);
    await expectLater(
      find.byKey(_goldenKey),
      matchesGoldenFile('goldens/add_plant_photo_empty.png'),
    );
  });

  testWidgets('uses the common species name in the photo title', (
    tester,
  ) async {
    final app = _app(
      rooms: [
        RoomEntity(
          id: 'bedroom',
          userId: 'test',
          name: 'Camera',
          exposure: 'S',
          createdAt: DateTime.utc(2025),
        ),
      ],
    );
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
    await tester.tap(find.byKey(const ValueKey('add-plant-room-bedroom')));
    await tester.tap(find.byKey(const ValueKey('add-plant-next')));
    await tester.pumpAndSettle();

    expect(find.text('una foto di Pothos neon'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('selects and displays a gallery photo', (tester) async {
    _setPhoneViewport(tester);
    final app = _app(
      rooms: [
        RoomEntity(
          id: 'bedroom',
          userId: 'test',
          name: 'Camera',
          exposure: 'S',
          createdAt: DateTime.utc(2025),
        ),
      ],
    );
    addTearDown(app.router.dispose);
    final photo = File(
      '${Directory.current.path}${Platform.pathSeparator}'
      'test${Platform.pathSeparator}widget${Platform.pathSeparator}'
      'add_plant${Platform.pathSeparator}goldens${Platform.pathSeparator}'
      'add_plant_species_empty.png',
    );
    const channel = MethodChannel('plugins.flutter.io/image_picker');
    final calls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return photo.path;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null),
    );

    await tester.pumpWidget(app.widget);
    await _openPhotoStep(tester);
    await tester.ensureVisible(
      find.byKey(const ValueKey('add-plant-photo-gallery')),
    );
    await tester.tap(find.byKey(const ValueKey('add-plant-photo-gallery')));
    await tester.pumpAndSettle();

    expect(calls, hasLength(1));
    expect(calls.single.method, 'pickImage');
    expect(
      find.byKey(const ValueKey('add-plant-photo-preview')),
      findsOneWidget,
    );
    expect(find.text('nessuna foto (facoltativa)'), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('opens the system camera picker directly', (tester) async {
    _setPhoneViewport(tester);
    final app = _app(
      rooms: [
        RoomEntity(
          id: 'bedroom',
          userId: 'test',
          name: 'Camera',
          exposure: 'S',
          createdAt: DateTime.utc(2025),
        ),
      ],
    );
    addTearDown(app.router.dispose);
    const channel = MethodChannel('plugins.flutter.io/image_picker');
    final calls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null),
    );

    await tester.pumpWidget(app.widget);
    await _openPhotoStep(tester);
    await tester.ensureVisible(
      find.byKey(const ValueKey('add-plant-photo-camera')),
    );
    await tester.tap(find.byKey(const ValueKey('add-plant-photo-camera')));
    await tester.pumpAndSettle();

    expect(calls, hasLength(1));
    expect(calls.single.method, 'pickImage');
    final arguments = Map<Object?, Object?>.from(calls.single.arguments as Map);
    expect(arguments['source'], ImageSource.camera.index);
    expect(find.text('Vuoi scattare una foto?'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows picker errors inline without a SnackBar', (tester) async {
    _setPhoneViewport(tester);
    final app = _app(
      rooms: [
        RoomEntity(
          id: 'bedroom',
          userId: 'test',
          name: 'Camera',
          exposure: 'S',
          createdAt: DateTime.utc(2025),
        ),
      ],
    );
    addTearDown(app.router.dispose);
    const channel = MethodChannel('plugins.flutter.io/image_picker');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          channel,
          (_) async => throw PlatformException(
            code: 'picker_failure',
            message: 'offline',
          ),
        );
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null),
    );

    await tester.pumpWidget(app.widget);
    await _openPhotoStep(tester);
    await tester.ensureVisible(
      find.byKey(const ValueKey('add-plant-photo-gallery')),
    );
    await tester.tap(find.byKey(const ValueKey('add-plant-photo-gallery')));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Non è stato possibile scegliere la foto:'),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('add-plant-photo-error')), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('photo step fits enlarged text without overflow', (tester) async {
    _setPhoneViewport(tester);
    final app = _app(
      textScale: 1.5,
      rooms: [
        RoomEntity(
          id: 'bedroom',
          userId: 'test',
          name: 'Camera',
          exposure: 'S',
          createdAt: DateTime.utc(2025),
        ),
      ],
    );
    addTearDown(app.router.dispose);
    await tester.pumpWidget(app.widget);
    await _openPhotoStep(tester);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('room cards fit one and many entries without overflow', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.resetViewInsets);
    final rooms = [
      for (var index = 0; index < 12; index++)
        RoomEntity(
          id: 'room-$index',
          userId: 'test',
          name: 'Stanza $index',
          exposure: 'NE',
          createdAt: DateTime.utc(2025),
        ),
    ];
    for (final roomSet in [rooms.take(1).toList(), rooms]) {
      final app = _app(rooms: roomSet, textScale: 1.5);
      addTearDown(app.router.dispose);
      await tester.pumpWidget(app.widget);
      await _openPlaceStep(tester);
      await tester.ensureVisible(
        find.byKey(const ValueKey('add-plant-cultivation-soil')),
      );
      expect(
        find.byKey(const ValueKey('add-plant-cultivation-soil')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('quick room creation adds and selects the default room', (
    tester,
  ) async {
    final roomStream = StreamController<List<RoomEntity>>();
    addTearDown(roomStream.close);
    final repository = _FakeRoomRepository();
    final app = _app(
      roomsStream: roomStream.stream,
      roomRepository: repository,
      currentUser: const UserEntity(uid: 'test-user'),
    );
    addTearDown(app.router.dispose);
    await tester.pumpWidget(app.widget);
    roomStream.add(const []);
    await tester.pumpAndSettle();
    await _openPlaceStep(tester);
    await tester.tap(
      find.byKey(const ValueKey('add-plant-create-default-room')),
    );
    await tester.pumpAndSettle();

    expect(repository.addedRooms.single.name, 'Soggiorno');
    final createdRoom = repository.addedRooms.single;
    roomStream.add([createdRoom]);
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(
        find.byKey(ValueKey('add-plant-room-${createdRoom.id}')),
      ),
      matchesSemantics(
        label: 'Soggiorno, Esposizione: Sconosciuta',
        hasCheckedState: true,
        isChecked: true,
        isInMutuallyExclusiveGroup: true,
        hasTapAction: true,
      ),
    );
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
