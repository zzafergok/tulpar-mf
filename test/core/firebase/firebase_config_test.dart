import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mff/core/config/app_config.dart';
import 'package:tulpar_mff/core/config/flavor.dart';
import 'package:tulpar_mff/core/firebase/firebase_options_resolver.dart';
import 'package:tulpar_mff/core/firebase/firestore_service.dart';

void main() {
  group('FirebaseOptionsResolver', () {
    test('returns null when required Firebase defines are missing', () {
      final options = FirebaseOptionsResolver.fromEnvironment();
      expect(options, isNull);
    });

    test('builds FirebaseOptions when required defines are provided', () {
      final options = FirebaseOptionsResolver.fromEnvironment(
        apiKey: 'AIzaSyTestKey',
        appId: '1:123456:android:abcdef',
        messagingSenderId: '123456',
        projectId: 'tulpar-mff-dev',
        storageBucket: 'tulpar-mff-dev.appspot.com',
      );
      expect(options, isNotNull);
      expect(options!.projectId, 'tulpar-mff-dev');
      expect(options.storageBucket, 'tulpar-mff-dev.appspot.com');
    });
  });

  group('FirestoreService & AppConfig', () {
    test('NoopFirestoreService safely resolves null and no-ops writes', () async {
      const service = NoopFirestoreService();
      expect(service.isAvailable, isFalse);
      await expectLater(service.getUserProfile('usr_1'), completion(isNull));
      await expectLater(
        service.upsertUserProfile(userId: 'usr_1', data: {'name': 'Ada'}),
        completes,
      );
      await expectLater(service.deleteUserProfile('usr_1'), completes);
    });

    test('AppConfig disables Firebase emulator in production flavor', () {
      const prod = AppConfig(
        flavor: Flavor.production,
        apiBaseUrl: 'https://api.local',
        versionConfigUrl: '',
        enableLogging: false,
        enableAnalytics: true,
        enableCrashReporting: true,
        useDemoData: false,
        showExplorer: false,
      );
      expect(prod.useFirebaseEmulator, isFalse);
      expect(AppConfig.forFlavor(Flavor.production).useFirebaseEmulator, isFalse);
    });
  });
}
