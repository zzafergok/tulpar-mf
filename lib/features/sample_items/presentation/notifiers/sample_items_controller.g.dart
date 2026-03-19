// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sample_items_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SampleItemsController)
const sampleItemsControllerProvider = SampleItemsControllerProvider._();

final class SampleItemsControllerProvider
    extends $AsyncNotifierProvider<SampleItemsController, List<SampleItem>> {
  const SampleItemsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sampleItemsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sampleItemsControllerHash();

  @$internal
  @override
  SampleItemsController create() => SampleItemsController();
}

String _$sampleItemsControllerHash() =>
    r'ed33bb3aa51888f652a38d9b554bf16b1a849161';

abstract class _$SampleItemsController
    extends $AsyncNotifier<List<SampleItem>> {
  FutureOr<List<SampleItem>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<SampleItem>>, List<SampleItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<SampleItem>>, List<SampleItem>>,
              AsyncValue<List<SampleItem>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
