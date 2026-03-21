// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_activity_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RecentActivityController)
const recentActivityControllerProvider = RecentActivityControllerProvider._();

final class RecentActivityControllerProvider
    extends
        $AsyncNotifierProvider<RecentActivityController, List<ActivityItem>> {
  const RecentActivityControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentActivityControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentActivityControllerHash();

  @$internal
  @override
  RecentActivityController create() => RecentActivityController();
}

String _$recentActivityControllerHash() =>
    r'10ecd43824d73f33ddafc79d5321897bc61658e7';

abstract class _$RecentActivityController
    extends $AsyncNotifier<List<ActivityItem>> {
  FutureOr<List<ActivityItem>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<ActivityItem>>, List<ActivityItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ActivityItem>>, List<ActivityItem>>,
              AsyncValue<List<ActivityItem>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
