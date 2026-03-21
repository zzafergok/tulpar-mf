import 'package:flutter_template/core/result/result.dart';
import 'package:flutter_template/features/sample_items/data/repositories/sample_items_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../test_helpers/fakes.dart';

void main() {
  group('SampleItemsRepositoryImpl', () {
    test(
      'returns cached items before remote fetch when cache is fresh',
      () async {
        final local = FakeSampleItemsLocalDataSource([sampleItemDto()]);
        final remote = FakeSampleItemsRemoteDataSource(
          items: [sampleItemDto(id: 'remote-1')],
        );
        final preferences = FakeAppPreferences(
          initialValues: {
            'sample_items.cache.timestamp': DateTime.now()
                .toUtc()
                .toIso8601String(),
          },
        );
        final repository = SampleItemsRepositoryImpl(
          remoteDataSource: remote,
          localDataSource: local,
          preferences: preferences,
        );

        final result = await repository.getItems();

        expect(result, isA<Result<List<dynamic>>>());
        expect(
          result.maybeWhen(
            success: (items) => items.first.id,
            orElse: () => null,
          ),
          'sample-1',
        );
      },
    );

    test('fetches remote and writes cache when forced', () async {
      final local = FakeSampleItemsLocalDataSource();
      final remote = FakeSampleItemsRemoteDataSource(
        items: [sampleItemDto(id: 'remote-1')],
      );
      final preferences = FakeAppPreferences();
      final repository = SampleItemsRepositoryImpl(
        remoteDataSource: remote,
        localDataSource: local,
        preferences: preferences,
      );

      final result = await repository.getItems(forceRefresh: true);

      expect(
        result.maybeWhen(
          success: (items) => items.first.id,
          orElse: () => null,
        ),
        'remote-1',
      );
      expect(local.storedItems.first.id, 'remote-1');
      expect(preferences.getString('sample_items.cache.timestamp'), isNotNull);
    });

    test('fetches remote when cache timestamp is stale', () async {
      final local = FakeSampleItemsLocalDataSource([sampleItemDto()]);
      final remote = FakeSampleItemsRemoteDataSource(
        items: [sampleItemDto(id: 'remote-1')],
      );
      final preferences = FakeAppPreferences(
        initialValues: {
          'sample_items.cache.timestamp': DateTime.now()
              .toUtc()
              .subtract(const Duration(hours: 25))
              .toIso8601String(),
        },
      );
      final repository = SampleItemsRepositoryImpl(
        remoteDataSource: remote,
        localDataSource: local,
        preferences: preferences,
      );

      final result = await repository.getItems();

      expect(
        result.maybeWhen(
          success: (items) => items.first.id,
          orElse: () => null,
        ),
        'remote-1',
      );
      expect(local.storedItems.first.id, 'remote-1');
    });
  });
}
