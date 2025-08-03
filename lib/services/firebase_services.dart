import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:app_settings/app_settings.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluttertoast/fluttertoast.dart';

class FirebaseServices {
  FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  // Get the permission and get device token
  Future<void> requestPermissionAndDeviceToken() async {
    NotificationSettings settings = await firebaseMessaging.requestPermission();
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      Fluttertoast.showToast(
        msg: "Permission granted successfully.",
        textColor: Colors.white,
        backgroundColor: Colors.black87,
      );
      Timer(Duration(seconds: 3), () async {
        final deviceToken = await firebaseMessaging.getToken();
        Fluttertoast.showToast(
          msg: deviceToken.toString(),
          textColor: Colors.white,
          backgroundColor: Colors.black87,
        );
        if (kDebugMode) {
          print("Device Token: $deviceToken");
        }
      });
    } else {
      AppSettings.openAppSettings(type: AppSettingsType.notification);
    }
  }

  // For foreground
  Future<void> initFirebase() async {
    FirebaseMessaging.onMessage.listen((message) {
      if (Platform.isAndroid) {
        showNotification(
          body: message.notification!.body.toString(),
          title: message.notification!.title.toString(),
        );
      } else if (Platform.isIOS) {
        foreground();
      }
    });
  }

  // Step 1 to show the notification when app is active.
  Future<void> initFlutterLocalNotification() async {
    const AndroidInitializationSettings androidSetting =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSetting =
        DarwinInitializationSettings();
    const InitializationSettings initSetting = InitializationSettings(
      android: androidSetting,
      iOS: iosSetting,
    );
    await flutterLocalNotificationsPlugin.initialize(initSetting);
  }

  // Step 2 to show the notification on foreground
  Future<void> showNotification({String? body, String? title}) async {
    AndroidNotificationChannel channel = AndroidNotificationChannel(
      Random.secure().nextInt(100).toString(),
      "High_Importance_Channel",
      importance: Importance.max,
    );
    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          channel.id,
          channel.name,
          importance: Importance.high,
          priority: Priority.high,
        );
    DarwinNotificationDetails darwinNotificationDetails =
        DarwinNotificationDetails();

    NotificationDetails platformNotification = NotificationDetails(
      android: androidNotificationDetails,
      iOS: darwinNotificationDetails,
    );
    await flutterLocalNotificationsPlugin.show(
      0,
      title,
      body,
      platformNotification,
    );
  }

  // Show notification for IOS
  Future<void> foreground() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );
  }
}
