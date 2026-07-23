import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'date_attendance_controller.dart';
import 'attendance_detail_view.dart'; // 👈 make sure this file exists

class DateWiseAttendanceView extends StatelessWidget {
  DateWiseAttendanceView({super.key});

  final controller = Get.put(DateWiseAttendanceController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        title: const Text(
          "Date Wise Attendance",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Obx(() {
        if (controller.groupedData.isEmpty) {
          return const Center(child: Text("No Data Found"));
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: controller.groupedData.entries.map((entry) {
            final date = entry.key;
            final data = entry.value;

            return Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 📅 DATE
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, color: Colors.orange),
                      const SizedBox(width: 10),
                      Text(
                        date,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// 📊 STATUS ROW
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _statusBox(
                        count: data["Present"].toString(),
                        title: "Present",
                        color: Colors.green,
                        date: date,
                      ),
                      _statusBox(
                        count: data["Absent"].toString(),
                        title: "Absent",
                        color: Colors.red,
                        date: date,
                      ),
                      _statusBox(
                        count: data["Late"].toString(),
                        title: "Late",
                        color: Colors.orange,
                        date: date,
                      ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        );
      }),
    );
  }

  /// 🔥 UPDATED STATUS BOX (WITH NAVIGATION)
  Widget _statusBox({
    required String count,
    required String title,
    required Color color,
    required String date,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          Get.to(
                () => AttendanceDetailView(),
            arguments: {
              "date": date,
              "status": title,
            },
          );
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                count,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                style: TextStyle(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}