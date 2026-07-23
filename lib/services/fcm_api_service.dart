import 'dart:convert';
import 'package:http/http.dart' as http;

class FCMApiService {

  static const String serverKey = "PASTE_YOUR_FIREBASE_SERVER_KEY";

  static Future<void> sendNotification(String message) async {

    try {

      var url = Uri.parse("https://fcm.googleapis.com/fcm/send");

      var response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "key=$serverKey",
        },
        body: jsonEncode({
          "to": "/topics/all_users",
          "notification": {
            "title": "Admin Message",
            "body": message
          },
          "data": {
            "type": "employee"
          }
        }),
      );

      print("FCM RESPONSE STATUS : ${response.statusCode}");
      print("FCM RESPONSE BODY : ${response.body}");

    } catch (e) {

      print("Notification Error : $e");

    }
  }
}