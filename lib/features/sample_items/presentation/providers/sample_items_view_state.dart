import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/errors/failure_exception.dart';
import '../../../../core/widgets/async_view_state.dart';
import '../../domain/entities/sample_item.dart';
import '../notifiers/sample_items_controller.dart';
import '../notifiers/sample_items_search_query.dart';

final sampleItemsViewStateProvider = Provider<AsyncViewState<List<SampleItem>>>(
  (ref) {
    final asyncItems = ref.watch(sampleItemsControllerProvider);
    final query = ref.watch(sampleItemsSearchQueryProvider).toLowerCase();

    return asyncItems.when(
      data: (items) {
        final filtered = items
            .where(
              (item) =>
                  query.isEmpty ||
                  item.title.toLowerCase().contains(query) ||
                  item.summary.toLowerCase().contains(query),
            )
            .toList(growable: false);

        if (filtered.isEmpty) {
          return const AsyncViewState.empty();
        }

        return AsyncViewState.data(filtered);
      },
      loading: AsyncViewState<List<SampleItem>>.loading,
      error: (error, stackTrace) {
        final failure = switch (error) {
          FailureException(:final failure) => failure,
          _ => Failure.unexpected(message: error.toString()),
        };
        return AsyncViewState.error(failure);
      },
    );
  },
);
