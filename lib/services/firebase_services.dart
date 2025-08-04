import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:app_settings/app_settings.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_notification/main.dart';
import 'package:firebase_notification/screen/chat_screen.dart';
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
    } else {
      AppSettings.openAppSettings(type: AppSettingsType.notification);
    }
  }

  Future<String> getDeviceToken() async {
    final deviceToken = await firebaseMessaging.getToken();
    Fluttertoast.showToast(
      msg: deviceToken.toString(),
      textColor: Colors.white,
      backgroundColor: Colors.black87,
    );
    print("device token : $deviceToken");
    return deviceToken.toString();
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
  Future<void> initFlutterLocalNotification({RemoteMessage? message}) async {
    const AndroidInitializationSettings androidSetting =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSetting =
        DarwinInitializationSettings();
    const InitializationSettings initSetting = InitializationSettings(
      android: androidSetting,
      iOS: iosSetting,
    );
    await flutterLocalNotificationsPlugin.initialize(
      initSetting,

      ///
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (response.payload == 'chat') {
          navigateKey.currentState!.push(
            MaterialPageRoute(builder: (context) => ChatScreen()),
          );
        }
      },
    );
  }

  // Step 2 to show the notification on foreground for android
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
      payload: 'chat',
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

  //Handle message
  Future<void> handleMessage({RemoteMessage? message}) async {
    if (message!.data['type'] == "chat") {
      navigateKey.currentState!.push(
        MaterialPageRoute(builder: (context) => ChatScreen()),
      );
    }
  }

  // setup interact message
  Future<void> setUpInteractMessage() async {
    RemoteMessage? initialMessage = await FirebaseMessaging.instance
        .getInitialMessage();
    if (initialMessage != null) {
      handleMessage(message: initialMessage);
    }
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      handleMessage(message: message);
    });
  }
}
