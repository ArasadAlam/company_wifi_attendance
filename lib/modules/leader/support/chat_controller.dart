import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {

  final TextEditingController messageController = TextEditingController();
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  /// SEND MESSAGE
  void sendMessage() async {
    if (messageController.text.trim().isEmpty) return;

    await firestore.collection("messages").add({
      "text": messageController.text,
      "time": FieldValue.serverTimestamp(),
      "isMe": true,
    });

    messageController.clear();
  }

  /// GET MESSAGES (REAL TIME)
  Stream<QuerySnapshot> getMessages() {
    return firestore
        .collection("messages")
        .orderBy("time", descending: false)
        .snapshots();
  }
}