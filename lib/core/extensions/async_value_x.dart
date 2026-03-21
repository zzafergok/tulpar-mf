import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../errors/failure.dart';
import '../errors/failure_exception.dart';
import '../widgets/async_view_state.dart';

extension AsyncValueX<T> on AsyncValue<T> {
  AsyncViewState<T> toViewState({bool treatEmptyListAsEmpty = true}) {
    return when(
      data: (data) {
        if (treatEmptyListAsEmpty && data is List && data.isEmpty) {
          return const AsyncViewState.empty();
        }
        return AsyncViewState.data(data);
      },
      loading: AsyncViewState<T>.loading,
      error: (error, _) {
        final failure = switch (error) {
          FailureException(:final failure) => failure,
          _ => Failure.unexpected(message: error.toString()),
        };
        return AsyncViewState.error(failure);
      },
    );
  }
}
