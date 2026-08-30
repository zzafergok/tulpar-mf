import 'package:firebase_auth/firebase_auth.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

enum AuthMethod { google, apple, signOut, deleteAccount, none }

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
