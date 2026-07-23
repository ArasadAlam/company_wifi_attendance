import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../services/notification_service.dart';
import '../../services/fcm_api_service.dart';

class HomeController extends GetxController {

  /// Device Token
  var token = "".obs;

  /// Message Controller
  final TextEditingController messageController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getDeviceToken();
  }

  /// GET DEVICE TOKEN
  void getDeviceToken() async {

    try {

      String? deviceToken = await NotificationService.getToken();

      token.value = deviceToken ?? "";

      debugPrint("Device Token: $deviceToken");

    } catch (e) {

      debugPrint("Token Error: $e");

    }
  }

  /// SEND NOTIFICATION
  Future<void> sendNotificationToAll() async {

    String message = messageController.text.trim();

    /// Validate message
    if (message.isEmpty) {

      Get.snackbar(
        "Error",
        "Please enter message",
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    try {

      /// API Call
      await FCMApiService.sendNotification(message);

      Get.snackbar(
        "Success",
        "Notification sent to all users",
        snackPosition: SnackPosition.BOTTOM,
      );

      messageController.clear();

    } catch (e) {

      Get.snackbar(
        "Error",
        "Failed to send notification",
        snackPosition: SnackPosition.BOTTOM,
      );

      debugPrint("Notification Error: $e");
    }
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
