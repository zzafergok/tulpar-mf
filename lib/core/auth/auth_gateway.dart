import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'auth_user.dart';

abstract interface class AuthGateway {
  AuthUser? get currentUser;
  Stream<AuthUser?> authStateChanges();
  Future<AuthUser?> signInWithGoogle();
  Future<AuthUser?> signInWithApple();
  Future<void> signOut();
  Future<void> deleteAccount();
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

  @override
  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.delete();
    }
    await signOut();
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

  @override
  Future<void> deleteAccount() async {}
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

  @override
  Future<void> deleteAccount() async {}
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
