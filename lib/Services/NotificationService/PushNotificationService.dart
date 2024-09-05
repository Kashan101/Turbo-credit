import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:turbo_credit/Utils/Globals.dart' as globals;

import 'LocalNotificationServices.dart';

class PushNotificationService {
  callPushNotificationService(BuildContext context) async {
    FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
    await _firebaseMessaging.requestPermission();
    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    _firebaseMessaging.getToken().then((token) {
      debugPrint('Firebase Fcm Token: $token');
      globals.fcmToken = token;
    });
    await initLocalNotifications();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print(
          'Message title: ${message.notification?.title}, body: ${message.notification?.body}, data: ${message.data}');
      if (message.notification != null) {
        showNotification(message);
      }
    });
  }
}
