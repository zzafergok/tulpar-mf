import 'package:dio/dio.dart';
import 'package:flutter_template/core/result/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/failure_exception.dart';
import '../../../../core/network/network_providers.dart';
import '../../domain/entities/sample_item.dart';
import '../providers/sample_items_providers.dart';

part 'sample_items_controller.g.dart';

@riverpod
class SampleItemsController extends _$SampleItemsController {
  CancelToken? _cancelToken;

  @override
  Future<List<SampleItem>> build() async {
    ref.onDispose(() => _cancelToken?.cancel('disposed'));
    return _load(forceRefresh: false);
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _load(forceRefresh: true));
  }

  Future<List<SampleItem>> _load({required bool forceRefresh}) async {
    _cancelToken?.cancel();
    _cancelToken = ref.read(apiClientProvider).newCancelToken();

    final result = forceRefresh
        ? await ref
              .read(refreshSampleItemsUseCaseProvider)
              .call(cancelToken: _cancelToken)
        : await ref
              .read(getSampleItemsUseCaseProvider)
              .call(cancelToken: _cancelToken);

    return switch (result) {
      ResultSuccess<List<SampleItem>>(:final data) => data,
      ResultFailure<List<SampleItem>>(:final failure) => throw FailureException(
        failure,
      ),
    };
  }
}
