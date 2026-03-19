import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_items_search_query.g.dart';

@riverpod
class SampleItemsSearchQuery extends _$SampleItemsSearchQuery {
  @override
  String build() => '';

  void update(String value) {
    state = value.trim();
  }
}
