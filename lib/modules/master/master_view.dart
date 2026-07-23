import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../company/employee_list_view.dart';
import 'create_employee.dart';
import 'employee_list_view.dart';
import 'home_controller.dart';

class MasterView extends StatelessWidget {
  MasterView({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _headerSection(),
              const SizedBox(height: 30),
              _menuSection(context),
              const SizedBox(height: 40),
              _sendNotificationSection(),
            ],
          ),
        ),
      ),
    );
  }

  /// HEADER SECTION
  Widget _headerSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 25),
      decoration: const BoxDecoration(
        color: Color(0xffF5A623),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// TOP BAR
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 26,
                ),
              ),

              const Text(
                "Attendance Tracker",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),

              const Icon(Icons.settings, color: Colors.white),
            ],
          ),

          const SizedBox(height: 25),

          /// PROFILE
          Row(
            children: [
              const CircleAvatar(
                radius: 35,
                child: Icon(Icons.person, size: 35),
              ),

              const SizedBox(width: 15),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [

                  Text(
                    "Shaheen Uddin Ahmad",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),

                  SizedBox(height: 5),

                  Text(
                    "Artificial Soft",
                    style: TextStyle(
                        fontSize: 13,
                        color: Colors.white70),
                  ),
                ],
              )
            ],
          ),

          const SizedBox(height: 20),

          /// ROLE TAG
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "Master",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xffF5A623),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// MENU SECTION
  Widget _menuSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          /// CREATE EMPLOYEE CARD
          _menuCard(
            context: context,
            icon: Icons.person_add,
            title: "Create Employee",
            page: CreateEmployeeView(),
          ),

          /// EMPLOYEE LIST CARD
          _menuCard(
            context: context,
            icon: Icons.list,
            title: "Employee List",
            page: MasterEmployeeListView(),
          ),
        ],
      ),
    );
  }

  /// SEND NOTIFICATION
  Widget _sendNotificationSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Send Notification",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: controller.messageController,
            decoration: InputDecoration(
              hintText: "Enter notification message",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: controller.sendNotificationToAll,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffF5A623),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Send Notification",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// MENU CARD
  Widget _menuCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Widget page,
  }) {
    return GestureDetector(
      onTap: () {
        Get.to(() => page);
      },
      child: Container(
        height: 140,
        width: 150,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.grey.shade100,
              child: Icon(
                icon,
                size: 30,
                color: const Color(0xffF5A623),
              ),
            ),

            const SizedBox(height: 15),

            Text(
              title,
              style: const TextStyle(
                  fontWeight: FontWeight.w500),
            )
          ],
        ),
      ),
    );
  }
}