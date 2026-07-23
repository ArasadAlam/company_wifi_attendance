import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'attendance_detail_controller.dart';

class AttendanceDetailView extends StatelessWidget {
  AttendanceDetailView({super.key});

  final controller = Get.put(AttendanceDetailController());

  @override
  Widget build(BuildContext context) {
    final String date = Get.arguments['date'];
    final String status = Get.arguments['status'];

    controller.loadFilteredData(date, status);

    return Scaffold(
      appBar: AppBar(
        title: Text("$status List"),
        backgroundColor: Colors.orange,
      ),
      body: Obx(() {
        if (controller.filteredList.isEmpty) {
          return const Center(child: Text("No Data Found"));
        }

        return ListView.builder(
          itemCount: controller.filteredList.length,
          itemBuilder: (context, index) {
            final item = controller.filteredList[index];

            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(item.name ?? "No Name"),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Status: ${item.status}"),
                    Text("Date: ${item.date}"),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}