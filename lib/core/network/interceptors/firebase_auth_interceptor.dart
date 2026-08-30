import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

abstract interface class FirebaseIdTokenSource {
  Future<String?> getIdToken();
}

class FirebaseAuthIdTokenSource implements FirebaseIdTokenSource {
  const FirebaseAuthIdTokenSource();

  @override
  Future<String?> getIdToken() async {
    if (Firebase.apps.isEmpty) return null;

    final user = FirebaseAuth.instance.currentUser;
    return user?.getIdToken();
  }
}

class FirebaseAuthInterceptor extends Interceptor {
  FirebaseAuthInterceptor({
    required FirebaseIdTokenSource tokenSource,
    void Function()? onUnauthenticated,
  }) : _tokenSource = tokenSource,
       _onUnauthenticated = onUnauthenticated;

  final FirebaseIdTokenSource _tokenSource;
  final void Function()? _onUnauthenticated;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    unawaited(_attachToken(options, handler));
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _onUnauthenticated?.call();
    }
    super.onError(err, handler);
  }

  Future<void> _attachToken(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _tokenSource.getIdToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (_) {
      // The template must keep working before Firebase is configured.
    }

    handler.next(options);
  }
}
