import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';

/// This class handles Firebase Cloud Messaging (FCM) functionalities
/// for the application. It interacts with Firebase Messaging and Firestore
/// to manage FCM tokens and potentially send notifications.
class FCMController with ApiRepositoryProvider {
  FCMController._(); // Private constructor for singleton pattern

  /// Singleton instance of the FCMController
  static final instance = FCMController._();

  /// Instance of FlutterLocalNotificationsPlugin for showing local notifications
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Instance of DeviceInfoPlugin for retrieving device information

  /// Initializes FCM by retrieving the token and setting up message listening
  Future<void> init() async {
    await _initFCMToken();
    await _listenMessageOnAndroid();
    _listenFCMTokenChange();
  }

  /// Fetches the FCM token and potentially stores it in Firestore
  Future<void> _initFCMToken() async {
    _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    /// Get the current FCM token
    final fcmToken = await FirebaseMessaging.instance.getToken();
    if (fcmToken == null) return;
    await apiRepository.pushFCMToken(fcmToken);
  }

  /// Listens for incoming messages on Android and shows local notifications
  Future<void> _listenMessageOnAndroid() async {
    if (!Platform.isAndroid) return;

    /// Create a notification channel (high importance) on Android
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'kt_music_high_importance_channel', // Notification channel ID
      'High Importance Notifications', // Notification channel title
      importance: Importance.max, // Maximum importance for notifications
    );
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    /// Listen for incoming FCM messages
    FirebaseMessaging.onMessage.listen((message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;

      /// If the message contains a notification, show a local notification
      if (notification != null && android != null) {
        _flutterLocalNotificationsPlugin.show(
            notification.hashCode, // Use notification hash for ID
            notification.title,
            notification.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                channel.id, // Use the created notification channel
                channel.name,
                icon: 'mipmap/ic_launcher', // Icon for the notification
                // Other notification details as needed (e.g., priority, sound)
              ),
            ));
      }
    });
  }

  void _listenFCMTokenChange() {
    FirebaseMessaging.instance.onTokenRefresh.listen((fcm) async {
      log.d('FCM Token has change: $fcm');
      await apiRepository.pushFCMToken(fcm);
    });
  }

  Future<void> subcribe(String topic) =>
      FirebaseMessaging.instance.subscribeToTopic(topic);

  Future<void> unSubcribe(String topic) =>
      FirebaseMessaging.instance.unsubscribeFromTopic(topic);
}
