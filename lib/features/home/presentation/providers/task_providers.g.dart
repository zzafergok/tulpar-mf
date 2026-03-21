// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(taskRepository)
const taskRepositoryProvider = TaskRepositoryProvider._();

final class TaskRepositoryProvider
    extends $FunctionalProvider<TaskRepository, TaskRepository, TaskRepository>
    with $Provider<TaskRepository> {
  const TaskRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskRepositoryHash();

  @$internal
  @override
  $ProviderElement<TaskRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TaskRepository create(Ref ref) {
    return taskRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TaskRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TaskRepository>(value),
    );
  }
}

String _$taskRepositoryHash() => r'99ff777a6373426dccb894a7fc0aaa194dd2a3ce';

@ProviderFor(getTasksUseCase)
const getTasksUseCaseProvider = GetTasksUseCaseProvider._();

final class GetTasksUseCaseProvider
    extends
        $FunctionalProvider<GetTasksUseCase, GetTasksUseCase, GetTasksUseCase>
    with $Provider<GetTasksUseCase> {
  const GetTasksUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getTasksUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getTasksUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetTasksUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetTasksUseCase create(Ref ref) {
    return getTasksUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetTasksUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetTasksUseCase>(value),
    );
  }
}

String _$getTasksUseCaseHash() => r'037c85270e9450e2d214d653005f0610163580b9';

@ProviderFor(updateTaskUseCase)
const updateTaskUseCaseProvider = UpdateTaskUseCaseProvider._();

final class UpdateTaskUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateTaskUseCase,
          UpdateTaskUseCase,
          UpdateTaskUseCase
        >
    with $Provider<UpdateTaskUseCase> {
  const UpdateTaskUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateTaskUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateTaskUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateTaskUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateTaskUseCase create(Ref ref) {
    return updateTaskUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateTaskUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateTaskUseCase>(value),
    );
  }
}

String _$updateTaskUseCaseHash() => r'0bb597a34acd235fa99e3f4c2664ce0ea238d890';

@ProviderFor(deleteTaskUseCase)
const deleteTaskUseCaseProvider = DeleteTaskUseCaseProvider._();

final class DeleteTaskUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteTaskUseCase,
          DeleteTaskUseCase,
          DeleteTaskUseCase
        >
    with $Provider<DeleteTaskUseCase> {
  const DeleteTaskUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteTaskUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteTaskUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteTaskUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteTaskUseCase create(Ref ref) {
    return deleteTaskUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteTaskUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteTaskUseCase>(value),
    );
  }
}

String _$deleteTaskUseCaseHash() => r'4b3751dcee983d369eeee3f47008e34cc87cb09b';
