import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../company/create_employee_view.dart';
import 'create_employee.dart';
import 'employee_controller.dart';

class MasterEmployeeListView extends StatelessWidget {

  MasterEmployeeListView({super.key});

  final EmployeeController controller = Get.put(EmployeeController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Employee List"),
        centerTitle: true,
      ),

      body: Obx(() {

        if (controller.employees.isEmpty) {
          return const Center(
            child: Text("No Employee Found"),
          );
        }

        return ListView.builder(

          itemCount: controller.employees.length,

          itemBuilder: (context, index) {

            var doc = controller.employees[index];
            var data = doc.data() as Map<String, dynamic>;

            return Card(

              margin: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),

              elevation: 3,

              child: Padding(

                padding: const EdgeInsets.all(15),

                child: Column(

                  children: [

                    Row(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.blue,
                          child: const Icon(Icons.person, size: 30),
                        ),

                        const SizedBox(width: 15),

                        Expanded(

                          child: Column(

                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [

                              Text(
                                data["name"] ?? "",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text("ID : ${data["employeeId"] ?? ""}"),
                              Text("Phone : ${data["phone"] ?? ""}"),
                              Text("Email : ${data["email"] ?? ""}"),
                              Text("Position : ${data["position"] ?? ""}"),
                              Text("Department : ${data["department"] ?? ""}"),
                              Text("Salary : ${data["salary"] ?? ""}"),

                            ],
                          ),
                        )

                      ],
                    ),

                    const SizedBox(height:10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [

                        /// EDIT
                        IconButton(
                          icon: const Icon(Icons.edit,color: Colors.blue),
                          onPressed: () {

                            Get.to(() => const CreateEmployeeView());

                          },
                        ),

                        /// DELETE
                        IconButton(
                          icon: const Icon(Icons.delete,color: Colors.red),
                          onPressed: () {

                            Get.defaultDialog(
                              title: "Delete",
                              middleText: "Delete this employee?",
                              textConfirm: "Yes",
                              textCancel: "No",
                              onConfirm: () {
                                controller.deleteEmployee(doc.id);
                                Get.back();
                              },
                            );

                          },
                        ),

                      ],
                    )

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