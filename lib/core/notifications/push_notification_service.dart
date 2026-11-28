import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../logging/app_logger.dart';
import 'push_notification_message.dart';

enum PushNotificationAuthorizationStatus {
  notDetermined,
  denied,
  authorized,
  provisional,
  unavailable,
}

extension PushNotificationAuthorizationStatusX
    on PushNotificationAuthorizationStatus {
  bool get allowsDelivery {
    return this == PushNotificationAuthorizationStatus.authorized ||
        this == PushNotificationAuthorizationStatus.provisional;
  }
}

abstract interface class PushNotificationService {
  Future<PushNotificationAuthorizationStatus> authorizationStatus();

  Future<PushNotificationAuthorizationStatus> requestAuthorization();

  Future<String?> getToken();

  Stream<String> get tokenRefreshStream;

  Stream<PushNotificationMessage> get foregroundMessages;

  Stream<PushNotificationMessage> get notificationOpenedApp;

  Future<PushNotificationMessage?> getInitialMessage();

  Future<void> subscribeToTopic(String topic);

  Future<void> unsubscribeFromTopic(String topic);
}

class FirebasePushNotificationService implements PushNotificationService {
  FirebasePushNotificationService({
    required AppLogger logger,
    FirebaseMessaging? messaging,
  }) : _logger = logger,
       _messaging = messaging ?? FirebaseMessaging.instance;

  final AppLogger _logger;
  final FirebaseMessaging _messaging;

  @override
  Future<PushNotificationAuthorizationStatus> authorizationStatus() async {
    if (!_isFirebaseAvailable) {
      return PushNotificationAuthorizationStatus.unavailable;
    }

    final settings = await _messaging.getNotificationSettings();
    return settings.authorizationStatus.toTemplateStatus();
  }

  @override
  Future<PushNotificationAuthorizationStatus> requestAuthorization() async {
    if (!_isFirebaseAvailable) {
      return PushNotificationAuthorizationStatus.unavailable;
    }

    final settings = await _messaging.requestPermission();
    final status = settings.authorizationStatus.toTemplateStatus();
    _logger.info('Push notification authorization status: ${status.name}');
    return status;
  }

  @override
  Future<String?> getToken() async {
    if (!_isFirebaseAvailable) return null;

    try {
      return await _messaging.getToken();
    } catch (error, stackTrace) {
      _logger.warning(
        'Unable to read the FCM token.',
        error: error,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  @override
  Stream<String> get tokenRefreshStream {
    if (!_isFirebaseAvailable) return const Stream.empty();
    return _messaging.onTokenRefresh;
  }

  @override
  Stream<PushNotificationMessage> get foregroundMessages {
    if (!_isFirebaseAvailable) return const Stream.empty();
    return FirebaseMessaging.onMessage.map(
      PushNotificationMessage.fromRemoteMessage,
    );
  }

  @override
  Stream<PushNotificationMessage> get notificationOpenedApp {
    if (!_isFirebaseAvailable) return const Stream.empty();
    return FirebaseMessaging.onMessageOpenedApp.map(
      PushNotificationMessage.fromRemoteMessage,
    );
  }

  @override
  Future<PushNotificationMessage?> getInitialMessage() async {
    if (!_isFirebaseAvailable) return null;

    final message = await _messaging.getInitialMessage();
    if (message == null) return null;
    return PushNotificationMessage.fromRemoteMessage(message);
  }

  @override
  Future<void> subscribeToTopic(String topic) async {
    if (!_isFirebaseAvailable) return;
    await _messaging.subscribeToTopic(topic);
  }

  @override
  Future<void> unsubscribeFromTopic(String topic) async {
    if (!_isFirebaseAvailable) return;
    await _messaging.unsubscribeFromTopic(topic);
  }

  bool get _isFirebaseAvailable => Firebase.apps.isNotEmpty;
}

class UnavailablePushNotificationService implements PushNotificationService {
  const UnavailablePushNotificationService();

  @override
  Future<PushNotificationAuthorizationStatus> authorizationStatus() async {
    return PushNotificationAuthorizationStatus.unavailable;
  }

  @override
  Future<PushNotificationAuthorizationStatus> requestAuthorization() async {
    return PushNotificationAuthorizationStatus.unavailable;
  }

  @override
  Future<String?> getToken() async => null;

  @override
  Stream<String> get tokenRefreshStream => const Stream.empty();

  @override
  Stream<PushNotificationMessage> get foregroundMessages =>
      const Stream.empty();

  @override
  Stream<PushNotificationMessage> get notificationOpenedApp {
    return const Stream.empty();
  }

  @override
  Future<PushNotificationMessage?> getInitialMessage() async => null;

  @override
  Future<void> subscribeToTopic(String topic) async {}

  @override
  Future<void> unsubscribeFromTopic(String topic) async {}
}

extension FirebaseAuthorizationStatusMapper on AuthorizationStatus {
  PushNotificationAuthorizationStatus toTemplateStatus() {
    return switch (this) {
      AuthorizationStatus.notDetermined =>
        PushNotificationAuthorizationStatus.notDetermined,
      AuthorizationStatus.denied ||
      AuthorizationStatus.deniedPermanently =>
        PushNotificationAuthorizationStatus.denied,
      AuthorizationStatus.authorized =>
        PushNotificationAuthorizationStatus.authorized,
      AuthorizationStatus.provisional =>
        PushNotificationAuthorizationStatus.provisional,
    };
  }
}
