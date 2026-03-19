import 'package:flutter_template/core/result/result.dart';
import 'package:flutter_template/features/sample_items/domain/use_cases/get_sample_items.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../test_helpers/fakes.dart';

void main() {
  test('GetSampleItemsUseCase delegates to repository', () async {
    final repository = FakeSampleItemsRepository(
      Result.success([sampleItem(id: 'sample-2')]),
    );
    final useCase = GetSampleItemsUseCase(repository);

    final result = await useCase();

    expect(switch (result) {
      ResultSuccess<List<dynamic>>(:final data) => data.first.id,
      _ => null,
    }, 'sample-2');
    expect(repository.forceRefreshSeen, isFalse);
  });
}
