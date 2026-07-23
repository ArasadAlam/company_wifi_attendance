import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../leader/employee list/employee_list_controller.dart';
import '../leader/employee_attendance/employee_attendance_controller.dart';



class CompanyLeaderAttendanceView extends StatelessWidget {
  CompanyLeaderAttendanceView({super.key});

  final AttendanceController controller = Get.put(AttendanceController());

  // Name Text Controller
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          "Attendance Dashboard",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                /// Profile Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      controller.imageFile.value != null
                          ? ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.file(
                          File(controller.imageFile.value!.path),
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                      )
                          : Container(
                        height: 120,
                        width: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(Icons.person, size: 50),
                      ),
                      const SizedBox(height: 10),

                      /// Name Input
                      TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          hintText: "Enter Employee Name",
                          prefixIcon: const Icon(Icons.person),
                          filled: true,
                          fillColor: Colors.grey[100],
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 14, horizontal: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// Location
                _infoCard(
                  icon: Icons.location_on,
                  title: "Current Location",
                  value: controller.location.value,
                ),

                const SizedBox(height: 10),

                /// Check-In / Out
                Row(
                  children: [
                    Expanded(
                      child: _infoCard(
                        icon: Icons.login,
                        title: "Check In",
                        value: controller.checkInTime.value,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _infoCard(
                        icon: Icons.logout,
                        title: "Check Out",
                        value: controller.checkOutTime.value,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// Buttons
                Row(
                  children: [
                    Expanded(
                      child: _actionButton(
                        text: "Check In",
                        color: Colors.green,
                        onTap: controller.checkIn,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _actionButton(
                        text: "Check Out",
                        color: Colors.red,
                        onTap: controller.checkOut,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// Submit Button
                controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    backgroundColor: Colors.blueAccent,
                  ),
                  onPressed: () async {
                    controller.employeeName.value =
                        nameController.text;

                    await controller.submitAttendance();

                    if (Get.isRegistered<EmployeeListController>()) {
                      Get.find<EmployeeListController>()
                          .loadEmployees();
                    }
                  },
                  child: const Text(
                    "Submit Attendance",
                    style: TextStyle(fontSize: 16),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔥 CLEAR OLD DATA BUTTON (IMPORTANT)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Colors.black,
                  ),
                  onPressed: () async {
                    await controller.storage.clearAll();
                    Get.snackbar("Done", "All old data cleared");
                  },
                  child: const Text(
                    "Clear Old Data",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                    const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 4),
                Text(value.isEmpty ? "--" : value,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _actionButton({
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      onPressed: onTap,
      child: Text(
        text,
        style:
        const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}