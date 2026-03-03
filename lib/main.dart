import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'routes/app_pages.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// Initialize Firebase
  await Firebase.initializeApp();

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

      /// Optional fallback home

    );
  }
}