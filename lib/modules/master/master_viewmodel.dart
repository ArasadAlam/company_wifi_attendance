import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MasterViewModel extends GetxController {

  /// Notification message controller
  final TextEditingController messageController = TextEditingController();

  /// Send notification to all employees
  void sendNotificationToAll() {

    String message = messageController.text.trim();

    if (message.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter a notification message",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    /// TODO: Yaha Firebase / API notification logic add kar sakte ho

    Get.snackbar(
      "Success",
      "Notification sent successfully",
      snackPosition: SnackPosition.BOTTOM,
    );

    messageController.clear();
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}