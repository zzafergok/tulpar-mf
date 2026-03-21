// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_state_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Basit bir authentication durum yönetimi sağlayan Notifier.
///
/// Gerçek projede bu sınıf bir repository'ye bağlanmalı ve
/// token/user bilgilerini yönetmelidir.

@ProviderFor(AuthState)
const authStateProvider = AuthStateProvider._();

/// Basit bir authentication durum yönetimi sağlayan Notifier.
///
/// Gerçek projede bu sınıf bir repository'ye bağlanmalı ve
/// token/user bilgilerini yönetmelidir.
final class AuthStateProvider extends $NotifierProvider<AuthState, AuthStatus> {
  /// Basit bir authentication durum yönetimi sağlayan Notifier.
  ///
  /// Gerçek projede bu sınıf bir repository'ye bağlanmalı ve
  /// token/user bilgilerini yönetmelidir.
  const AuthStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateHash();

  @$internal
  @override
  AuthState create() => AuthState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthStatus>(value),
    );
  }
}

String _$authStateHash() => r'a76ea9a18b2968c299029f8a79065b45c44364c1';

/// Basit bir authentication durum yönetimi sağlayan Notifier.
///
/// Gerçek projede bu sınıf bir repository'ye bağlanmalı ve
/// token/user bilgilerini yönetmelidir.

abstract class _$AuthState extends $Notifier<AuthStatus> {
  AuthStatus build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AuthStatus, AuthStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthStatus, AuthStatus>,
              AuthStatus,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

/// Sadece giriş yapmış olma durumuna hızlıca bakmak için bool provider.

@ProviderFor(isAuthenticated)
const isAuthenticatedProvider = IsAuthenticatedProvider._();

/// Sadece giriş yapmış olma durumuna hızlıca bakmak için bool provider.

final class IsAuthenticatedProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Sadece giriş yapmış olma durumuna hızlıca bakmak için bool provider.
  const IsAuthenticatedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isAuthenticatedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isAuthenticatedHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isAuthenticated(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isAuthenticatedHash() => r'e9498f74c2b4c135b2a98f8fd8c9ae835a5ca274';
