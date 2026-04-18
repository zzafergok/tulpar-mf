import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../storage/app_preferences.dart';

part 'auth_providers.g.dart';

enum AuthStatus { authenticated, unauthenticated }

enum AuthMethod { google, apple, signOut, none }

@riverpod
class ActiveAuthMethod extends _$ActiveAuthMethod {
  @override
  AuthMethod build() => AuthMethod.none;

  AuthMethod get current => state;

  set current(AuthMethod method) => state = method;
}

@riverpod
AuthStatus authStatus(Ref ref) {
  final preferences = ref.watch(appPreferencesProvider);
  final hasAccessToken = preferences.accessToken?.isNotEmpty ?? false;
  final hasRefreshToken = preferences.refreshToken?.isNotEmpty ?? false;
  return hasAccessToken || hasRefreshToken
      ? AuthStatus.authenticated
      : AuthStatus.unauthenticated;
}

@riverpod
class AuthController extends _$AuthController {
  @override
  FutureOr<void> build() {
    // Initial state is derived from app preferences via authStatusProvider.
  }

  Future<void> signInWithGoogle() async {
    await _signIn(AuthMethod.google, providerTag: 'google');
  }

  Future<void> signInWithApple() async {
    await _signIn(AuthMethod.apple, providerTag: 'apple');
  }

  Future<void> signOut() async {
    ref.read(activeAuthMethodProvider.notifier).current = AuthMethod.signOut;
    state = const AsyncValue.loading();
    try {
      final preferences = ref.read(appPreferencesProvider);
      await preferences.setAccessToken(null);
      await preferences.setRefreshToken(null);
      ref.invalidate(authStatusProvider);
      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    } finally {
      ref.read(activeAuthMethodProvider.notifier).current = AuthMethod.none;
    }
  }

  Future<void> _signIn(AuthMethod method, {required String providerTag}) async {
    ref.read(activeAuthMethodProvider.notifier).current = method;
    state = const AsyncValue.loading();
    try {
      final preferences = ref.read(appPreferencesProvider);
      await preferences.setAccessToken('demo_${providerTag}_access_token');
      await preferences.setRefreshToken('demo_${providerTag}_refresh_token');
      ref.invalidate(authStatusProvider);
      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    } finally {
      ref.read(activeAuthMethodProvider.notifier).current = AuthMethod.none;
    }
  }
}
