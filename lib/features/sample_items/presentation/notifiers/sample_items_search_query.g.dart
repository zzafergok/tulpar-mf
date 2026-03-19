// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sample_items_search_query.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SampleItemsSearchQuery)
const sampleItemsSearchQueryProvider = SampleItemsSearchQueryProvider._();

final class SampleItemsSearchQueryProvider
    extends $NotifierProvider<SampleItemsSearchQuery, String> {
  const SampleItemsSearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sampleItemsSearchQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sampleItemsSearchQueryHash();

  @$internal
  @override
  SampleItemsSearchQuery create() => SampleItemsSearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$sampleItemsSearchQueryHash() =>
    r'8b0e159b385bb98c00d54ba721bbd46a1821147e';

abstract class _$SampleItemsSearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
