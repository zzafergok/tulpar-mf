import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_template/core/auth/auth_providers.dart';
import 'package:flutter_template/core/config/app_config.dart';
import 'package:flutter_template/core/config/flavor.dart';

import '../../test_helpers/fakes.dart';

void main() {
  test('authStatus is unknown while the Firebase user stream is loading', () {
    final fakeAuth = FakeAuthGateway();
    final container = ProviderContainer(
      overrides: [authGatewayProvider.overrideWithValue(fakeAuth)],
    );
    addTearDown(container.dispose);
    addTearDown(fakeAuth.close);

    expect(container.read(authStatusProvider), AuthStatus.unknown);
    expect(container.read(currentAuthUserProvider), isNull);
  });

  test('development config uses a demo user when Firebase is unavailable', () {
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.forFlavor(Flavor.development),
        ),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(authStatusProvider), AuthStatus.authenticated);
    expect(container.read(currentAuthUserProvider)?.id, 'template-demo-user');
  });

  test('signInWithGoogle authenticates with the Firebase user', () async {
    final fakeAuth = FakeAuthGateway();
    final container = ProviderContainer(
      overrides: [authGatewayProvider.overrideWithValue(fakeAuth)],
    );
    addTearDown(container.dispose);
    addTearDown(fakeAuth.close);

    await container.read(authControllerProvider.notifier).signInWithGoogle();

    final user = container.read(currentAuthUserProvider);
    expect(container.read(authStatusProvider), AuthStatus.authenticated);
    expect(user?.id, 'firebase-google-user');
    expect(user?.email, 'google@example.com');
    expect(user?.providerIds, contains('google.com'));
  });

  test('signInWithApple authenticates with the Firebase user', () async {
    final fakeAuth = FakeAuthGateway();
    final container = ProviderContainer(
      overrides: [authGatewayProvider.overrideWithValue(fakeAuth)],
    );
    addTearDown(container.dispose);
    addTearDown(fakeAuth.close);

    await container.read(authControllerProvider.notifier).signInWithApple();

    final user = container.read(currentAuthUserProvider);
    expect(container.read(authStatusProvider), AuthStatus.authenticated);
    expect(user?.id, 'firebase-apple-user');
    expect(user?.providerIds, contains('apple.com'));
  });

  test('signOut clears the Firebase session', () async {
    final fakeAuth = FakeAuthGateway(
      initialUser: const AuthUser(
        id: 'firebase-user',
        email: 'user@example.com',
        providerIds: ['google.com'],
      ),
    );
    final container = ProviderContainer(
      overrides: [authGatewayProvider.overrideWithValue(fakeAuth)],
    );
    addTearDown(container.dispose);
    addTearDown(fakeAuth.close);

    expect(container.read(authStatusProvider), AuthStatus.authenticated);

    await container.read(authControllerProvider.notifier).signOut();

    expect(container.read(authStatusProvider), AuthStatus.unknown);
    expect(container.read(currentAuthUserProvider), isNull);
  });
}
