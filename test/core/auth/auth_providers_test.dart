import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_template/core/auth/auth_providers.dart';
import 'package:flutter_template/core/storage/app_preferences.dart';

import '../../test_helpers/fakes.dart';

void main() {
  test('authStatus is unauthenticated without stored tokens', () {
    final container = ProviderContainer(
      overrides: [
        appPreferencesProvider.overrideWithValue(FakeAppPreferences()),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(authStatusProvider), AuthStatus.unauthenticated);
  });

  test(
    'signInWithGoogle stores tokens and authenticates the session',
    () async {
      final fakePreferences = FakeAppPreferences();
      final container = ProviderContainer(
        overrides: [appPreferencesProvider.overrideWithValue(fakePreferences)],
      );
      addTearDown(container.dispose);

      await container.read(authControllerProvider.notifier).signInWithGoogle();

      expect(fakePreferences.accessToken, isNotNull);
      expect(fakePreferences.refreshToken, isNotNull);
      expect(container.read(authStatusProvider), AuthStatus.authenticated);
    },
  );

  test('signOut clears stored tokens', () async {
    final fakePreferences = FakeAppPreferences(
      initialValues: {'accessToken': 'token', 'refreshToken': 'refresh'},
    );
    final container = ProviderContainer(
      overrides: [appPreferencesProvider.overrideWithValue(fakePreferences)],
    );
    addTearDown(container.dispose);

    await container.read(authControllerProvider.notifier).signOut();

    expect(fakePreferences.accessToken, isNull);
    expect(fakePreferences.refreshToken, isNull);
    expect(container.read(authStatusProvider), AuthStatus.unauthenticated);
  });
}
