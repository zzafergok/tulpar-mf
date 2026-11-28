import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../config/app_config.dart';
import '../logging/app_logger.dart';
import '../notifications/push_notification_background_handler.dart';
import 'firebase_options_resolver.dart';

class FirebaseInitResult {
  const FirebaseInitResult({
    required this.isConfigured,
    required this.emulatorEnabled,
  });

  final bool isConfigured;
  final bool emulatorEnabled;
}

Future<FirebaseInitResult> initializeFirebase({
  required AppConfig config,
  required AppLogger logger,
}) async {
  try {
    if (Firebase.apps.isEmpty) {
      final options = FirebaseOptionsResolver.fromEnvironment();
      if (options != null) {
        await Firebase.initializeApp(options: options);
      } else {
        await Firebase.initializeApp();
      }
    }

    var emulatorEnabled = false;
    if (config.useFirebaseEmulator) {
      await FirebaseAuth.instance.useAuthEmulator(
        config.firebaseEmulatorHost,
        9099,
      );
      FirebaseFirestore.instance.useFirestoreEmulator(
        config.firebaseEmulatorHost,
        8080,
      );
      emulatorEnabled = true;
      logger.info(
        'Firebase Emulator Suite connected (${config.firebaseEmulatorHost}).',
      );
    }

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    logger.info('Firebase initialized.');
    return FirebaseInitResult(
      isConfigured: true,
      emulatorEnabled: emulatorEnabled,
    );
  } catch (error, stackTrace) {
    logger.warning(
      'Firebase is not configured yet. Run `flutterfire configure` or pass '
      '`--dart-define=FIREBASE_*` flags to enable Firebase Auth & Firestore.',
      error: error,
      stackTrace: stackTrace,
    );
    return const FirebaseInitResult(
      isConfigured: false,
      emulatorEnabled: false,
    );
  }
}
