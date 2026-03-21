// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_feed_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TaskFeedController)
const taskFeedControllerProvider = TaskFeedControllerProvider._();

final class TaskFeedControllerProvider
    extends $AsyncNotifierProvider<TaskFeedController, List<TaskItem>> {
  const TaskFeedControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskFeedControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskFeedControllerHash();

  @$internal
  @override
  TaskFeedController create() => TaskFeedController();
}

String _$taskFeedControllerHash() =>
    r'5d698c0863ba5c70a840ae7af4d85922d00f98f9';

abstract class _$TaskFeedController extends $AsyncNotifier<List<TaskItem>> {
  FutureOr<List<TaskItem>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<TaskItem>>, List<TaskItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<TaskItem>>, List<TaskItem>>,
              AsyncValue<List<TaskItem>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
