import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'chat_view.dart';




class SupportController extends GetxController {

  var supportOptions = [
    {
      "title": "Call Support",
      "subtitle": "+91 9849948083",
      "icon": "call",
    },
    {
      "title": "Email Support",
      "subtitle": "support@company.com",
      "icon": "email",
    },
    {
      "title": "Live Chat",
      "subtitle": "Chat with our team",
      "icon": "chat",
    },
    {
      "title": "FAQ",
      "subtitle": "Frequently asked questions",
      "icon": "faq",
    },
  ].obs;

  /// CALL
  Future<void> makeCall(String phone) async {
    final Uri url = Uri(scheme: 'tel', path: phone);

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      Get.snackbar("Error", "Cannot make call");
    }
  }

  /// EMAIL
  Future<void> sendEmail(String email) async {
    final Uri url = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Support Request',
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      Get.snackbar("Error", "Cannot send email");
    }
  }

  /// ✅ CLEAN ACTION HANDLER
  void handleAction(Map<String, dynamic> data) {

    switch (data['icon']) {

      case "call":
        makeCall(data['subtitle']);
        break;

      case "email":
        sendEmail(data['subtitle']);
        break;

      case "chat":
        openChat(); // ✅ Separate method (clean code)
        break;

      case "faq":
        Get.snackbar("FAQ", "Opening FAQ...");
        break;

      default:
        Get.snackbar(data['title'], "Action triggered");
    }
  }

  /// ✅ CHAT NAVIGATION (BEST PRACTICE)
  void openChat() {
    Get.to(() => const ChatView());
  }
}