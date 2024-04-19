import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/services/model/device_fcm_token/device_fcm_token.dart';

/// This class handles Firebase Cloud Messaging (FCM) functionalities
/// for the application. It interacts with Firebase Messaging and Firestore
/// to manage FCM tokens and potentially send notifications.
class FCMController with FirebaseFireStoreProvider {
  FCMController._(); // Private constructor for singleton pattern

  /// Singleton instance of the FCMController
  static final instance = FCMController._();

  /// Instance of FlutterLocalNotificationsPlugin for showing local notifications
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Instance of DeviceInfoPlugin for retrieving device information
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  /// Initializes FCM by retrieving the token and setting up message listening
  Future<void> init() async {
    await _initFCMToken();
    await _listenMessageOnAndroid();
    _listenFCMTokenChange();
  }

  /// Fetches the FCM token and potentially stores it in Firestore
  Future<void> _initFCMToken() async {
    /// Get the current FCM token
    final fcmToken = await FirebaseMessaging.instance.getToken();
    if (fcmToken == null) return;
    await _pushFCM(fcmToken);
  }

  Future<void> _pushFCM(String fcm) async {
    DeviceFcmToken? deviceFcmToken;

    /// Handle Android device information
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await _deviceInfo.androidInfo;
      deviceFcmToken = DeviceFcmToken(
          deviceId: androidInfo.id, deviceName: androidInfo.model, token: fcm);
    }

    /// TODO: Implement for iOS - handle device information retrieval and token storage

    /// Check if deviceFcmToken was created (null for non-Android)
    if (deviceFcmToken == null) return;

    try {
      /// Attempt to push the FCM token to Firestore (implementation assumed)
      await fireStore.pushFCMToken(deviceFcmToken: deviceFcmToken);
    } catch (error) {
      /// Log and display an error message if pushing the token fails
      log.e(error);
      nav.showSnackBar(error: error);
    }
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
      await _pushFCM(fcm);
    });
  }
}
