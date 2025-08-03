import 'dart:async';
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



}
