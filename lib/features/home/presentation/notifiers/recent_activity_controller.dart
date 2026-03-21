import 'package:flutter_template/core/result/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/failure_exception.dart';
import '../../domain/entities/activity_item.dart';
import '../providers/home_providers.dart';

part 'recent_activity_controller.g.dart';

@riverpod
class RecentActivityController extends _$RecentActivityController {
  @override
  Future<List<ActivityItem>> build() async {
    return _load();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }

  Future<List<ActivityItem>> _load() async {
    final result = await ref
        .read(getRecentActivityUseCaseProvider)
        .call();

    return switch (result) {
      ResultSuccess<List<ActivityItem>>(:final data) => data,
      ResultFailure<List<ActivityItem>>(:final failure) =>
        throw FailureException(failure),
    };
  }
}
