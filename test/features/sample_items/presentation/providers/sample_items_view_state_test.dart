import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_template/core/network/api_client.dart';
import 'package:flutter_template/core/network/network_providers.dart';
import 'package:flutter_template/core/result/result.dart';
import 'package:flutter_template/core/errors/failure.dart';
import 'package:flutter_template/core/widgets/index.dart';
import 'package:flutter_template/features/sample_items/domain/entities/sample_item.dart';
import 'package:flutter_template/features/sample_items/domain/use_cases/get_sample_items.dart';
import 'package:flutter_template/features/sample_items/domain/use_cases/refresh_sample_items.dart';
import 'package:flutter_template/features/sample_items/presentation/providers/sample_items_providers.dart';
import 'package:flutter_template/features/sample_items/presentation/notifiers/sample_items_controller.dart';
import 'package:flutter_template/features/sample_items/presentation/notifiers/sample_items_search_query.dart';
import 'package:flutter_template/features/sample_items/presentation/providers/sample_items_view_state.dart';

import '../../../../test_helpers/fakes.dart';

class MockSearchQuery extends SampleItemsSearchQuery {
  MockSearchQuery(this.initialValue);
  final String initialValue;

  @override
  String build() => initialValue;
}

void main() {
  group('SampleItemsViewState', () {
    test('returns loading state initially', () {
      final repository = FakeSampleItemsRepository(
        Result<List<SampleItem>>.success([]),
      );
      
      final container = ProviderContainer(
        overrides: [
          apiClientProvider.overrideWithValue(ApiClient(Dio())),
          getSampleItemsUseCaseProvider.overrideWithValue(
            GetSampleItemsUseCase(repository),
          ),
          refreshSampleItemsUseCaseProvider.overrideWithValue(
            RefreshSampleItemsUseCase(repository),
          ),
        ],
      );
      addTearDown(container.dispose);

      final state = container.read(sampleItemsViewStateProvider);
      expect(state, isA<AsyncViewStateLoading<List<SampleItem>>>());
    });

    test('returns data state with filtered items when search query is applied', () async {
      final List<SampleItem> mockItems = [
        SampleItem(
          id: '1',
          title: 'Apple',
          summary: 'Fruit',
          isEnabled: true,
          updatedAt: DateTime.now(),
        ),
        SampleItem(
          id: '2',
          title: 'Banana',
          summary: 'Fruit',
          isEnabled: true,
          updatedAt: DateTime.now(),
        ),
      ];
      
      final repository = FakeSampleItemsRepository(Result<List<SampleItem>>.success(mockItems));

      final container = ProviderContainer(
        overrides: [
          apiClientProvider.overrideWithValue(ApiClient(Dio())),
          getSampleItemsUseCaseProvider.overrideWithValue(
            GetSampleItemsUseCase(repository),
          ),
          refreshSampleItemsUseCaseProvider.overrideWithValue(
            RefreshSampleItemsUseCase(repository),
          ),
          sampleItemsSearchQueryProvider.overrideWith(() => MockSearchQuery('apple')),
        ],
      );
      addTearDown(container.dispose);

      // Wait for the controller to load
      await container.read(sampleItemsControllerProvider.future);

      final state = container.read(sampleItemsViewStateProvider);
      expect(state, isA<AsyncViewStateData<List<SampleItem>>>());
      final data = (state as AsyncViewStateData<List<SampleItem>>).data;
      expect(data.length, 1);
      expect(data.first.title, 'Apple');
    });

    test('returns error state when use case fails', () async {
      final repository = FakeSampleItemsRepository(
        Result<List<SampleItem>>.failure(const NetworkFailure(message: 'Error')),
      );

      final container = ProviderContainer(
        overrides: [
          apiClientProvider.overrideWithValue(ApiClient(Dio())),
          getSampleItemsUseCaseProvider.overrideWithValue(
            GetSampleItemsUseCase(repository),
          ),
          refreshSampleItemsUseCaseProvider.overrideWithValue(
            RefreshSampleItemsUseCase(repository),
          ),
        ],
      );
      addTearDown(container.dispose);

      // Listen to the provider to ensure it stays active
      container.listen(sampleItemsViewStateProvider, (prev, next) {});

      // Trigger the build
      try {
        await container.read(sampleItemsControllerProvider.future);
      } catch (_) {
        // expected failure
      }

      // We need multiple ticks for the side-effect (provider update) to propagate
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      final state = container.read(sampleItemsViewStateProvider);
      expect(state, isA<AsyncViewStateError<List<SampleItem>>>());
    });
  });
}
