import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'leader_attendance_controller.dart';

class LeaderAttendanceView extends StatelessWidget {

  final controller = Get.put(LeaderAttendanceController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: const Text("Leader Attendance")),

      body: Padding(
      

        padding: const EdgeInsets.all(16),

        child: Column(
  
          children: [

            TextField(
              controller: controller.name,
              decoration: const InputDecoration(
                labelText: "Leader Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:10),

            TextField(
              controller: controller.department,
              decoration: const InputDecoration(
                labelText: "Department",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:20),

            Obx(()=> Text("Latitude : ${controller.latitude.value}")),
            Obx(()=> Text("Longitude : ${controller.longitude.value}")),

            const SizedBox(height:20),

            ElevatedButton(
              onPressed: (){
                controller.markCheckIn();
              },
              child: const Text("Check In"),
            ),

            Obx(()=> Text("Check In Time : ${controller.checkIn.value}")),

            const SizedBox(height:10),

            ElevatedButton(
              onPressed: (){
                controller.markCheckOut();
              },
              child: const Text("Check Out"),
            ),

            Obx(()=> Text("Check Out Time : ${controller.checkOut.value}")),

            const SizedBox(height:10),

            Obx(()=> Text(
              "Status : ${controller.status.value}",
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold
              ),
            )),

            const SizedBox(height:20),

            ElevatedButton(
              onPressed: (){
                controller.saveAttendance();
              },
              child: const Text("Submit Attendance"),
            )

          ],

        ),

      ),

    );

  }

}