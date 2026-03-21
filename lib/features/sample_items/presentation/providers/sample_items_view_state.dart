import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/index.dart';
import '../../domain/entities/sample_item.dart';
import '../notifiers/sample_items_controller.dart';
import '../notifiers/sample_items_search_query.dart';

final sampleItemsViewStateProvider = Provider<AsyncViewState<List<SampleItem>>>(
  (ref) {
    final asyncItems = ref.watch(sampleItemsControllerProvider);
    final query = ref.watch(sampleItemsSearchQueryProvider).toLowerCase();

    return asyncItems.whenData((items) {
      return items
          .where(
            (item) =>
                query.isEmpty ||
                item.title.toLowerCase().contains(query) ||
                item.summary.toLowerCase().contains(query),
          )
          .toList(growable: false);
    }).toViewState();
  },
);
