import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../date_attendance/date_attendance_view.dart';
import 'employee_list_controller.dart';

class EmployeeListView extends StatelessWidget {
  EmployeeListView({super.key});

  final controller = Get.put(EmployeeListController());

  /// 🎨 STATUS COLOR
  Color getStatusColor(String status) {
    switch (status) {
      case "Late":
        return Colors.orange;
      case "Half Day":
        return Colors.red;
      case "Absent":
        return Colors.grey;
      default:
        return Colors.green;
    }
  }

  /// ✅ STATUS BADGE (Clean Style)
  Widget statusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: getStatusColor(status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: getStatusColor(status),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6F9),

      /// 🔝 APP BAR (Clean)
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text(
          "Employees",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.clearFilter,
          ),
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: () {
              Get.to(() => DateWiseAttendanceView());
            },
          ),
        ],
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),

          /// 🔍 SEARCH
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: controller.search,
              decoration: InputDecoration(
                hintText: "Search employee",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.all(14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          /// 📅 FILTER BUTTON
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff4A00E0),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 2,
                ),
                onPressed: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                    initialDate: DateTime.now(),
                  );

                  if (picked != null) {
                    controller.filterByDate(
                      picked.toString().split(" ")[0],
                    );
                  }
                },
                child: const Text("Filter by Date"),
              ),
            ),
          ),

          const SizedBox(height: 10),

          /// 📊 SUMMARY
          Obx(() => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total Present",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    controller.totalPresent.toString(),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          )),

          const SizedBox(height: 10),

          /// 📋 LIST
          Expanded(
            child: Obx(() {
              if (controller.filteredList.isEmpty) {
                return const Center(child: Text("No Data Found"));
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.filteredList.length,
                itemBuilder: (context, index) {
                  final emp = controller.filteredList[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),

                    /// 👇 CUSTOM ROW (Better than ListTile)
                    child: Row(
                      children: [
                        /// 👤 AVATAR
                        CircleAvatar(
                          radius: 25,
                          backgroundImage:
                          FileImage(File(emp.imagePath)),
                        ),

                        const SizedBox(width: 12),

                        /// 📊 INFO
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                emp.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                emp.date,
                                style: const TextStyle(fontSize: 12),
                              ),
                              Text(
                                "In: ${emp.checkIn}  |  Out: ${emp.checkOut}",
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),

                        /// STATUS + DELETE
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            statusBadge(emp.status),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () =>
                                  controller.deleteEmployee(index),
                              child: const Icon(Icons.delete,
                                  color: Colors.red, size: 20),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}