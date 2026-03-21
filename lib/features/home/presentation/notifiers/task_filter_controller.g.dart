// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_filter_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TaskFilterController)
const taskFilterControllerProvider = TaskFilterControllerProvider._();

final class TaskFilterControllerProvider
    extends $NotifierProvider<TaskFilterController, TaskFilterState> {
  const TaskFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskFilterControllerHash();

  @$internal
  @override
  TaskFilterController create() => TaskFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TaskFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TaskFilterState>(value),
    );
  }
}

String _$taskFilterControllerHash() =>
    r'92c6f14c34e2b9562f93f93b0747213bf15fae62';

abstract class _$TaskFilterController extends $Notifier<TaskFilterState> {
  TaskFilterState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<TaskFilterState, TaskFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TaskFilterState, TaskFilterState>,
              TaskFilterState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
