import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

class NotificationService {

  /// Firebase Messaging Instance
  static final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;

  /// Local Notification Plugin
  static final FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  /// ===============================
  /// INIT NOTIFICATION
  /// ===============================

  static Future<void> init() async {

    /// Request Notification Permission
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    /// Subscribe Topic
    await _firebaseMessaging.subscribeToTopic("all_users");
    print("Subscribed to topic : all_users");

    /// Get Device Token
    String? token = await _firebaseMessaging.getToken();
    print("FCM TOKEN : $token");

    /// Local Notification Initialization
    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
    InitializationSettings(android: androidSettings);

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (response) {
        print("Notification clicked");
      },
    );

    /// ===============================
    /// FOREGROUND MESSAGE LISTENER
    /// ===============================

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {

      print("Notification Received");
      print("TITLE : ${message.notification?.title}");
      print("BODY : ${message.notification?.body}");

      showNotification(
        message.notification?.title ?? "",
        message.notification?.body ?? "",
      );
    });

    /// ===============================
    /// BACKGROUND CLICK
    /// ===============================

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {

      print("Notification Clicked (Background)");

      handleMessage(message);

    });

    /// ===============================
    /// TERMINATED STATE
    /// ===============================

    RemoteMessage? initialMessage =
    await _firebaseMessaging.getInitialMessage();

    if (initialMessage != null) {

      print("Notification opened from terminated state");

      handleMessage(initialMessage);
    }
  }

  /// ===============================
  /// SHOW LOCAL NOTIFICATION
  /// ===============================

  static Future<void> showNotification(String title, String body) async {

    const AndroidNotificationDetails androidDetails =
    AndroidNotificationDetails(
      'channelId',
      'channelName',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails details =
    NotificationDetails(android: androidDetails);

    await _localNotifications.show(
      0,
      title,
      body,
      details,
    );
  }

  /// ===============================
  /// HANDLE NOTIFICATION CLICK
  /// ===============================

  static void handleMessage(RemoteMessage message) {

    if (message.data['type'] == 'employee') {

      print("Navigate to Employee List");

      Get.toNamed('/employeeList');
    }
  }

  /// ===============================
  /// GET DEVICE TOKEN
  /// ===============================

  static Future<String?> getToken() async {

    String? token = await _firebaseMessaging.getToken();

    print("FCM TOKEN: $token");

    return token;
  }

  /// ===============================
  /// UNSUBSCRIBE TOPIC
  /// ===============================

  static Future<void> unsubscribeTopic() async {

    await _firebaseMessaging.unsubscribeFromTopic("all_users");

    print("Unsubscribed from topic : all_users");
  }

  /// ===============================
  /// SEND NOTIFICATION (BACKEND API)
  /// ===============================

  static Future<void> sendNotification(String message) async {

    try {

      var url = Uri.parse("http://10.21.5.37:3000/sendNotification");

      var response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "message": message
        }),
      );

      print("API RESPONSE : ${response.body}");

    } catch (e) {

      print("Notification API Error : $e");

    }
  }
}