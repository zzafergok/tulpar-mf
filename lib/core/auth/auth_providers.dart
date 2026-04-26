import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../config/app_config.dart';

part 'auth_providers.g.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

enum AuthMethod { google, apple, signOut, none }

class AuthUser {
  const AuthUser({
    required this.id,
    required this.providerIds,
    this.email,
    this.displayName,
    this.photoUrl,
    this.isEmailVerified = false,
  });

  factory AuthUser.fromFirebaseUser(User user) {
    return AuthUser(
      id: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
      isEmailVerified: user.emailVerified,
      providerIds: user.providerData
          .map((provider) => provider.providerId)
          .toList(growable: false),
    );
  }

  final String id;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final bool isEmailVerified;
  final List<String> providerIds;

  String get displayLabel {
    final name = displayName?.trim();
    if (name != null && name.isNotEmpty) return name;

    final mail = email?.trim();
    if (mail != null && mail.isNotEmpty) return mail;

    return id;
  }
}

abstract interface class AuthGateway {
  AuthUser? get currentUser;
  Stream<AuthUser?> authStateChanges();
  Future<AuthUser?> signInWithGoogle();
  Future<AuthUser?> signInWithApple();
  Future<void> signOut();
}

final authGatewayProvider = Provider<AuthGateway>((ref) {
  final config = ref.watch(appConfigProvider);
  if (Firebase.apps.isEmpty) {
    if (config.useDemoData) {
      return const DemoAuthGateway();
    }
    return const UnavailableAuthGateway();
  }

  try {
    return FirebaseAuthGateway(FirebaseAuth.instance);
  } catch (_) {
    if (config.useDemoData) {
      return const DemoAuthGateway();
    }
    return const UnavailableAuthGateway();
  }
});

@Riverpod(keepAlive: true)
Stream<AuthUser?> authUser(Ref ref) {
  return ref.watch(authGatewayProvider).authStateChanges();
}

@Riverpod(keepAlive: true)
AuthUser? currentAuthUser(Ref ref) {
  final gateway = ref.watch(authGatewayProvider);
  return ref
      .watch(authUserProvider)
      .when(
        data: (user) => user,
        loading: () => gateway.currentUser,
        error: (_, __) => gateway.currentUser,
      );
}

@Riverpod(keepAlive: true)
AuthStatus authStatus(Ref ref) {
  final gateway = ref.watch(authGatewayProvider);
  final user = ref.watch(authUserProvider);

  return user.when(
    data: (value) =>
        value == null ? AuthStatus.unauthenticated : AuthStatus.authenticated,
    loading: () => gateway.currentUser == null
        ? AuthStatus.unknown
        : AuthStatus.authenticated,
    error: (_, __) => AuthStatus.unauthenticated,
  );
}

@Riverpod(keepAlive: true)
class ActiveAuthMethod extends _$ActiveAuthMethod {
  @override
  AuthMethod build() => AuthMethod.none;

  AuthMethod get current => state;

  set current(AuthMethod method) => state = method;
}

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  FutureOr<void> build() {
    // Session state is sourced from FirebaseAuth via authUserProvider.
  }

  Future<void> signInWithGoogle() async {
    await _run(AuthMethod.google, () {
      return ref.read(authGatewayProvider).signInWithGoogle();
    });
  }

  Future<void> signInWithApple() async {
    await _run(AuthMethod.apple, () {
      return ref.read(authGatewayProvider).signInWithApple();
    });
  }

  Future<void> signOut() async {
    await _run(AuthMethod.signOut, () {
      return ref.read(authGatewayProvider).signOut();
    });
  }

  Future<void> _run(AuthMethod method, Future<void> Function() action) async {
    ref.read(activeAuthMethodProvider.notifier).current = method;
    state = const AsyncValue.loading();

    try {
      await action();
      ref
        ..invalidate(authUserProvider)
        ..invalidate(authStatusProvider)
        ..invalidate(currentAuthUserProvider);
      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    } finally {
      ref.read(activeAuthMethodProvider.notifier).current = AuthMethod.none;
    }
  }
}

class FirebaseAuthGateway implements AuthGateway {
  FirebaseAuthGateway(this._auth);

  final FirebaseAuth _auth;

  static Future<void>? _googleInitialisation;
  static bool _isGoogleInitialised = false;

  @override
  AuthUser? get currentUser {
    final user = _auth.currentUser;
    return user == null ? null : AuthUser.fromFirebaseUser(user);
  }

  @override
  Stream<AuthUser?> authStateChanges() {
    return _auth.userChanges().map(
      (user) => user == null ? null : AuthUser.fromFirebaseUser(user),
    );
  }

  @override
  Future<AuthUser?> signInWithGoogle() async {
    if (kIsWeb) {
      final credential = await _auth.signInWithPopup(GoogleAuthProvider());
      return _userFromCredential(credential);
    }

    final googleSignIn = GoogleSignIn.instance;
    _googleInitialisation ??= googleSignIn.initialize().then((_) {
      _isGoogleInitialised = true;
    });
    await _googleInitialisation;

    if (!googleSignIn.supportsAuthenticate()) {
      throw UnsupportedError(
        'Google Sign-In authenticate() is not supported on this platform.',
      );
    }

    final googleUser = await googleSignIn.authenticate();
    final idToken = googleUser.authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      throw StateError('Google Sign-In did not return an ID token.');
    }

    final credential = GoogleAuthProvider.credential(idToken: idToken);
    final userCredential = await _auth.signInWithCredential(credential);
    return _userFromCredential(userCredential);
  }

  @override
  Future<AuthUser?> signInWithApple() async {
    if (kIsWeb) {
      final provider = AppleAuthProvider()
        ..addScope('email')
        ..addScope('name');
      final credential = await _auth.signInWithPopup(provider);
      return _userFromCredential(credential);
    }

    final rawNonce = _generateNonce();
    final hashedNonce = _sha256(rawNonce);
    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: hashedNonce,
    );

    final identityToken = appleCredential.identityToken;
    if (identityToken == null || identityToken.isEmpty) {
      throw StateError('Apple Sign-In did not return an identity token.');
    }

    final oauthCredential = OAuthProvider(
      'apple.com',
    ).credential(idToken: identityToken, rawNonce: rawNonce);
    final userCredential = await _auth.signInWithCredential(oauthCredential);
    return _userFromCredential(userCredential);
  }

  @override
  Future<void> signOut() async {
    await Future.wait<void>([
      _auth.signOut(),
      if (!kIsWeb && _isGoogleInitialised) GoogleSignIn.instance.signOut(),
    ]);
  }

  AuthUser? _userFromCredential(UserCredential credential) {
    final user = credential.user;
    return user == null ? null : AuthUser.fromFirebaseUser(user);
  }
}

class UnavailableAuthGateway implements AuthGateway {
  const UnavailableAuthGateway();

  @override
  AuthUser? get currentUser => null;

  @override
  Stream<AuthUser?> authStateChanges() => Stream<AuthUser?>.value(null);

  @override
  Future<AuthUser?> signInWithGoogle() {
    throw StateError(
      'Firebase is not configured. Run `flutterfire configure`, add the '
      'generated Firebase options/config files, and enable Google Sign-In in '
      'Firebase Authentication.',
    );
  }

  @override
  Future<AuthUser?> signInWithApple() {
    throw StateError(
      'Firebase is not configured. Run `flutterfire configure`, add the '
      'generated Firebase options/config files, and enable Apple Sign-In in '
      'Firebase Authentication.',
    );
  }

  @override
  Future<void> signOut() async {}
}

class DemoAuthGateway implements AuthGateway {
  const DemoAuthGateway();

  static const _demoUser = AuthUser(
    id: 'template-demo-user',
    email: 'demo@flutter-template.local',
    displayName: 'Template Demo',
    providerIds: ['demo'],
  );

  @override
  AuthUser? get currentUser => _demoUser;

  @override
  Stream<AuthUser?> authStateChanges() => Stream<AuthUser?>.value(_demoUser);

  @override
  Future<AuthUser?> signInWithGoogle() async => _demoUser;

  @override
  Future<AuthUser?> signInWithApple() async => _demoUser;

  @override
  Future<void> signOut() async {}
}

String _generateNonce([int length = 32]) {
  const charset =
      '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
  final random = Random.secure();
  return List.generate(
    length,
    (_) => charset[random.nextInt(charset.length)],
  ).join();
}

String _sha256(String input) {
  final bytes = utf8.encode(input);
  return sha256.convert(bytes).toString();
}
