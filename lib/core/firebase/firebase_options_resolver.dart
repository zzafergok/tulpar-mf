import 'package:firebase_core/firebase_core.dart';

/// `--dart-define` üzerinden sağlanan değerlerden [FirebaseOptions] üretir.
///
/// Proje `flutterfire configure` ile oluşturulan `firebase_options.dart`
/// dosyasını eklediğinde doğrudan o dosya da kullanılabilir. Değerler verilmediyse
/// `null` döner; böylece native config (`google-services.json` /
/// `GoogleService-Info.plist`) ile veya Firebase kurulmadan önce güvenli çalışır.
abstract final class FirebaseOptionsResolver {
  static FirebaseOptions? fromEnvironment({
    String apiKey = const String.fromEnvironment('FIREBASE_API_KEY'),
    String appId = const String.fromEnvironment('FIREBASE_APP_ID'),
    String messagingSenderId = const String.fromEnvironment(
      'FIREBASE_MESSAGING_SENDER_ID',
    ),
    String projectId = const String.fromEnvironment('FIREBASE_PROJECT_ID'),
    String authDomain = const String.fromEnvironment('FIREBASE_AUTH_DOMAIN'),
    String storageBucket = const String.fromEnvironment(
      'FIREBASE_STORAGE_BUCKET',
    ),
    String measurementId = const String.fromEnvironment(
      'FIREBASE_MEASUREMENT_ID',
    ),
    String iosBundleId = const String.fromEnvironment('FIREBASE_IOS_BUNDLE_ID'),
  }) {
    if (apiKey.isEmpty ||
        appId.isEmpty ||
        messagingSenderId.isEmpty ||
        projectId.isEmpty) {
      return null;
    }

    return FirebaseOptions(
      apiKey: apiKey,
      appId: appId,
      messagingSenderId: messagingSenderId,
      projectId: projectId,
      authDomain: authDomain.isEmpty ? null : authDomain,
      storageBucket: storageBucket.isEmpty ? null : storageBucket,
      measurementId: measurementId.isEmpty ? null : measurementId,
      iosBundleId: iosBundleId.isEmpty ? null : iosBundleId,
    );
  }
}
