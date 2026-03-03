import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'company_controller.dart';
import 'create_employee_view.dart';
import 'employee_list_view.dart';
import 'attendance_view.dart';
import 'leader_list_view.dart';
import 'leader_attendance_view.dart';
import 'set_location_view.dart';
import '../login/login_view.dart';   // 👈 LoginView import

class CompanyView extends GetView<CompanyController> {
  const CompanyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),

      body: Column(
        children: [

          /// ===== HEADER =====
          Container(
            height: 260,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xffF4A62A),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),

            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// Top Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        /// Back Arrow + Title
                        Row(
                          children: [

                            IconButton(
                              icon: const Icon(Icons.arrow_back,
                                  color: Colors.white),
                              onPressed: () {

                                /// Go To Login Page
                                Get.offAll(() => const LoginView());

                              },
                            ),

                            const Text(
                              "Attendance\nTracker",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                          ],
                        ),

                        const Icon(Icons.settings,color: Colors.white)
                      ],
                    ),

                    const SizedBox(height: 25),

                    /// Profile Row
                    Row(
                      children: [

                        const CircleAvatar(
                          radius: 35,
                          backgroundImage: AssetImage("assets/profile.jpg"),
                        ),

                        const SizedBox(width: 15),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [

                            Text(
                              "Shaheen Uddin Ahmad",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              "Artificial Soft",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                ),
                            ),

                          ],
                        )
                      ],
                    ),

                    const SizedBox(height: 20),

                    /// Company Button
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 8),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: const Text(
                          "Company",
                          style: TextStyle(
                            color: Color(0xffF4A62A),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// ===== GRID MENU =====
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,

                children: [

                  buildCard(Icons.work,"Create Employee",(){
                    Get.to(() => CreateEmployeeView());
                  }),

                  buildCard(Icons.list_alt,"Employee List",(){
                    Get.to(() => EmployeeListView());
                  }),

                  buildCard(Icons.calendar_today,"Date Wise Attendance",(){
                    Get.to(() => AttendanceView());
                  }),

                  buildCard(Icons.people,"Leader List",(){
                    Get.to(() => LeaderListView());
                  }),

                  buildCard(Icons.person,"Leader Attendance",(){
                    Get.to(() => LeaderAttendanceView());
                  }),

                  buildCard(Icons.location_on,"Set Location",(){
                    Get.to(() => SetLocationView());
                  }),

                ],
              ),
            ),
          )

        ],
      ),
    );
  }

  /// ===== CARD WIDGET =====
  Widget buildCard(IconData icon,String title,VoidCallback? onTap) {

    return GestureDetector(
      onTap: onTap,

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0,5),
            )
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              height: 55,
              width: 55,

              decoration: BoxDecoration(
                color: const Color(0xfff2f2f2),
                shape: BoxShape.circle,

                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 5,
                  )
                ],
              ),

              child: Icon(icon,color: const Color(0xffF4A62A)),
            ),

            const SizedBox(height: 15),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            )

          ],
        ),
      ),
    );
  }
}