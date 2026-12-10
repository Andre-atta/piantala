import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar/isar.dart';
import 'package:mocktail/mocktail.dart';
import 'package:piantala/core/errors/app_exception.dart';
import 'package:piantala/data/local/collections/species_cache_collection.dart';
import 'package:piantala/data/repositories/species_repository_impl.dart';
import 'package:piantala/data/services/local_catalog_service.dart';
import 'package:piantala/data/services/plantbook_cloud_service.dart';
import 'package:piantala/presentation/providers/species_search_providers.dart';

const _speciesId = 'chlorophytum comosum';

class _MockPlantbookCloudService extends Mock
    implements PlantbookCloudService {}

class _MockLocalCatalogService extends Mock implements LocalCatalogService {}

Future<void> _putCache(Isar isar, SpeciesCacheCollection cache) async {
  await isar.writeTxn(() async {
    await isar.speciesCacheCollections.put(cache);
  });
}

SpeciesCacheCollection _cache({
  required DateTime cachedAt,
}) =>
    SpeciesCacheCollection()
      ..apiId = _speciesId
      ..commonName = 'Spider plant'
      ..scientificName = 'Chlorophytum comosum'
      ..wateringFrequencyDays = 7
      ..lightRequirement = 'medium'
      ..humidityRequirement = 'medium'
      ..needsMisting = false
      ..directSunTolerance = false
      ..droughtTolerant = false
      ..propagationMethods = []
      ..funFacts = []
      ..cachedAt = cachedAt
      ..ttlDays = 30;

void main() {
  late Isar isar;
  late Directory tempDirectory;
  late _MockPlantbookCloudService cloudService;
  late _MockLocalCatalogService localCatalogService;
  late SpeciesRepositoryImpl repository;

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
  });

  setUp(() async {
    tempDirectory = Directory.systemTemp.createTempSync('species-cache-test-');
    isar = await Isar.open(
      [SpeciesCacheCollectionSchema],
      directory: tempDirectory.path,
      name: 'species_${DateTime.now().microsecondsSinceEpoch}',
    );
    cloudService = _MockPlantbookCloudService();
    localCatalogService = _MockLocalCatalogService();
    repository = SpeciesRepositoryImpl(
      cloudService: cloudService,
      localCatalogService: localCatalogService,
      isar: isar,
    );
    when(
      () => localCatalogService.getSpeciesDetail(any()),
    ).thenAnswer((_) async => null);
  });

  tearDown(() async {
    await isar.close(deleteFromDisk: true);
    tempDirectory.deleteSync(recursive: true);
  });

  test('returns a valid cache without requesting Function or catalog', () async {
    final cached = _cache(cachedAt: DateTime.now());
    await _putCache(isar, cached);

    final result = await repository.getSpeciesDetails(_speciesId);

    expect(result.id, cached.id);
    expect(await isar.speciesCacheCollections.count(), 1);
    verifyNever(() => cloudService.getSpeciesDetail(any()));
    verifyNever(() => localCatalogService.getSpeciesDetail(any()));
  });

  test('writes successful Function data when cache is absent', () async {
    when(
      () => cloudService.getSpeciesDetail(_speciesId),
    ).thenAnswer((_) async => _functionData);

    final result = await repository.getSpeciesDetails(_speciesId);

    expect(result.apiId, _speciesId);
    expect(result.commonName, 'Spider plant');
    expect(await isar.speciesCacheCollections.count(), 1);
  });

  test('returns expired cache after Function failure and marks provider stale',
      () async {
    final cached = _cache(
      cachedAt: DateTime.now().subtract(const Duration(days: 31)),
    );
    await _putCache(isar, cached);
    when(
      () => cloudService.getSpeciesDetail(_speciesId),
    ).thenThrow(const EncyclopediaApiException('Function failed'));

    final result = await repository.getSpeciesDetails(_speciesId);
    final container = ProviderContainer(
      overrides: [speciesRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    final details = await container.read(
      speciesDetailsProvider(_speciesId).future,
    );

    expect(result.id, cached.id);
    expect(details['isStale'], isTrue);
    expect(await isar.speciesCacheCollections.count(), 1);
  });

  test('throws and writes no record when Function fails without cache',
      () async {
    when(
      () => cloudService.getSpeciesDetail(_speciesId),
    ).thenThrow(const EncyclopediaApiException('Function failed'));

    await expectLater(
      repository.getSpeciesDetails(_speciesId),
      throwsA(isA<EncyclopediaApiException>()),
    );

    expect(await isar.speciesCacheCollections.count(), 0);
  });

}

const _functionData = <String, dynamic>{
  'pid': _speciesId,
  'common_name': 'Spider plant',
  'scientific_name': 'Chlorophytum comosum',
  'min_soil_moist': 30,
  'min_light_lux': 1000,
  'max_light_lux': 10000,
  'min_env_humid': 40,
  'min_temp': 10,
  'max_temp': 30,
};
