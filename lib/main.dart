import 'package:company_wifi_attendance/services/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'routes/app_pages.dart';



Future<void> subscribeTopic() async {
  try {
    await FirebaseMessaging.instance.subscribeToTopic("all_users");
    print("Topic successfully subscribed");
  } catch (e) {
    print("Topic subscribe failed: $e");
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// Initialize Firebase
  await Firebase.initializeApp();

  /// Subscribe Topic
  await subscribeTopic();

  /// Initialize Notification Service
  await NotificationService.init();

  /// Initialize Hive
  await Hive.initFlutter();

  /// Open Hive Boxes
  await Hive.openBox("employees");
  await Hive.openBox("leaders");
  await Hive.openBox("attendance");
  await Hive.openBox("location");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      /// GetX Routing
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }
}