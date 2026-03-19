import 'package:dio/dio.dart';
import 'package:flutter_template/core/network/api_client.dart';
import 'package:flutter_template/core/network/network_providers.dart';
import 'package:flutter_template/core/result/result.dart';
import 'package:flutter_template/features/sample_items/domain/use_cases/get_sample_items.dart';
import 'package:flutter_template/features/sample_items/domain/use_cases/refresh_sample_items.dart';
import 'package:flutter_template/features/sample_items/presentation/notifiers/sample_items_controller.dart';
import 'package:flutter_template/features/sample_items/presentation/providers/sample_items_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../test_helpers/fakes.dart';

void main() {
  test('SampleItemsController loads initial items', () async {
    final repository = FakeSampleItemsRepository(
      Result.success([sampleItem(id: 'controller-1')]),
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

    final items = await container.read(sampleItemsControllerProvider.future);

    expect(items.single.id, 'controller-1');
  });
}
