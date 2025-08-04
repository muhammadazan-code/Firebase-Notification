import 'package:firebase_notification/services/firebase_services.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  FirebaseServices firebaseServices = FirebaseServices();
  @override
  void initState() {
    super.initState();
    firebaseServices.requestPermissionAndDeviceToken();
    firebaseServices.initFlutterLocalNotification();
    firebaseServices.getDeviceToken();
    firebaseServices.initFirebase();
    firebaseServices.setUpInteractMessage();
    firebaseServices.foreground();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("PUSH NOTIFICATION"))),
      body: SafeArea(
        child: Column(
          children: [Center(child: Text("Welcome to Push Notification"))],
        ),
      ),
    );
  }
}
