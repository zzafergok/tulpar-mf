import 'package:firebase_messaging/firebase_messaging.dart';

class PushNotificationMessage {
  const PushNotificationMessage({
    required this.id,
    required this.data,
    this.title,
    this.body,
    this.sentTime,
  });

  factory PushNotificationMessage.fromRemoteMessage(RemoteMessage message) {
    return PushNotificationMessage(
      id: message.messageId ?? message.hashCode.toString(),
      title: message.notification?.title,
      body: message.notification?.body,
      data: Map<String, String>.unmodifiable(
        message.data.map((key, value) => MapEntry(key, value.toString())),
      ),
      sentTime: message.sentTime,
    );
  }

  final String id;
  final String? title;
  final String? body;
  final Map<String, String> data;
  final DateTime? sentTime;

  bool get hasDisplayContent {
    return (title != null && title!.trim().isNotEmpty) ||
        (body != null && body!.trim().isNotEmpty);
  }
}
