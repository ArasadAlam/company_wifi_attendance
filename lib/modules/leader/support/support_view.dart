import 'package:company_wifi_attendance/modules/leader/support/support_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SupportView extends GetView<SupportController> {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: const Text("Support"),
        centerTitle: true,
        backgroundColor: Colors.orange,
        elevation: 0,
      ),

      body: Column(
        children: [
          _headerCard(),
          Expanded(child: _supportList()),
        ],
      ),
    );
  }

  Widget _headerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Help & Support",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "We're here to assist you",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _supportList() {
    return Obx(() {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.supportOptions.length,
        itemBuilder: (context, index) {
          final data = controller.supportOptions[index];
          return _supportCard(data);
        },
      );
    });
  }

  Widget _supportCard(Map<String, dynamic> data) {

    IconData iconData;

    switch (data['icon']) {
      case "call":
        iconData = Icons.call;
        break;
      case "email":
        iconData = Icons.email;
        break;
      case "chat":
        iconData = Icons.chat;
        break;
      case "faq":
        iconData = Icons.help;
        break;
      default:
        iconData = Icons.support;
    }

    return GestureDetector(
      onTap: () {
        controller.handleAction(data); // ✅ CLEAN CALL
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6,
              offset: const Offset(2, 3),
            )
          ],
        ),
        child: Row(
          children: [

            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.orange.shade100,
              child: Icon(iconData, color: Colors.orange),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['title'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    data['subtitle'],
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}