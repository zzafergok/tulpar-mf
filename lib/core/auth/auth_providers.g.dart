// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ActiveAuthMethod)
const activeAuthMethodProvider = ActiveAuthMethodProvider._();

final class ActiveAuthMethodProvider
    extends $NotifierProvider<ActiveAuthMethod, AuthMethod> {
  const ActiveAuthMethodProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeAuthMethodProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeAuthMethodHash();

  @$internal
  @override
  ActiveAuthMethod create() => ActiveAuthMethod();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthMethod value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthMethod>(value),
    );
  }
}

String _$activeAuthMethodHash() => r'1d13a808fb0b02bde106d66f5f90b7d7f69118f1';

abstract class _$ActiveAuthMethod extends $Notifier<AuthMethod> {
  AuthMethod build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AuthMethod, AuthMethod>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthMethod, AuthMethod>,
              AuthMethod,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(authStatus)
const authStatusProvider = AuthStatusProvider._();

final class AuthStatusProvider
    extends $FunctionalProvider<AuthStatus, AuthStatus, AuthStatus>
    with $Provider<AuthStatus> {
  const AuthStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStatusHash();

  @$internal
  @override
  $ProviderElement<AuthStatus> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthStatus create(Ref ref) {
    return authStatus(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthStatus>(value),
    );
  }
}

String _$authStatusHash() => r'98ed842995ef217ed38962de94d3a56d892de408';

@ProviderFor(AuthController)
const authControllerProvider = AuthControllerProvider._();

final class AuthControllerProvider
    extends $AsyncNotifierProvider<AuthController, void> {
  const AuthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authControllerHash();

  @$internal
  @override
  AuthController create() => AuthController();
}

String _$authControllerHash() => r'937ebe4886e5145d40fa765e0a5290cabcd43732';

abstract class _$AuthController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
