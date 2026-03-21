// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'priority_tasks_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PriorityTasksController)
const priorityTasksControllerProvider = PriorityTasksControllerProvider._();

final class PriorityTasksControllerProvider
    extends
        $AsyncNotifierProvider<PriorityTasksController, List<PriorityTask>> {
  const PriorityTasksControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'priorityTasksControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$priorityTasksControllerHash();

  @$internal
  @override
  PriorityTasksController create() => PriorityTasksController();
}

String _$priorityTasksControllerHash() =>
    r'aaaeeb30af932c4c0c54734fdac084eb8a6db117';

abstract class _$PriorityTasksController
    extends $AsyncNotifier<List<PriorityTask>> {
  FutureOr<List<PriorityTask>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<PriorityTask>>, List<PriorityTask>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<PriorityTask>>, List<PriorityTask>>,
              AsyncValue<List<PriorityTask>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
