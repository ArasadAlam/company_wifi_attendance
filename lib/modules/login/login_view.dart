import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login_viewmodel.dart';

class LoginView extends GetView<LoginViewModel> {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [

          Container(color: Colors.white),

          /// Top Circle
          Positioned(
            top: -80,
            right: -80,
            child: _buildCircle(250),
          ),

          /// Bottom Circle
          Positioned(
            bottom: -100,
            left: -100,
            child: _buildCircle(300),
          ),

          /// Main Card
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),

                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),

                    child: Container(
                      padding: const EdgeInsets.all(28),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.08),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          )
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [

                          const Icon(
                            Icons.auto_graph,
                            size: 70,
                            color: Colors.black87,
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "MILLENIANCE",
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              letterSpacing: 1.2,
                            ),
                          ),

                          Text(
                            "THE FUTURE IS ON",
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.grey,
                              letterSpacing: 1.5,
                            ),
                          ),


                          Text(
                            "THE FUTURE IS OFF",
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.grey,
                              letterSpacing: 1.5,
                            ),
                          ),

                          const SizedBox(height: 35),

                          Text(
                            "Attendance Tracker",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 26,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 40),

                          /// Name
                          _buildLabel("Name"),
                          const SizedBox(height: 8),

                          _buildTextField(
                            controller.nameController,
                            Icons.person,
                          ),

                          const SizedBox(height: 20),

                          /// Password
                          _buildLabel("Password"),
                          const SizedBox(height: 8),

                          Obx(() => _buildTextField(
                            controller.passwordController,
                            Icons.lock,
                            obscureText: controller.isPasswordHidden.value,
                            isPassword: true,
                          )),

                          const SizedBox(height: 45),

                          GestureDetector(
                            onTap: controller.login,

                            child: Container(
                              width: 200,
                              height: 55,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.black,

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(.2),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  )
                                ],
                              ),

                              child: Center(
                                child: Text(
                                  "Login",
                                  style: GoogleFonts.poppins(
                                    fontSize: 20,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Floating Circle
  Widget _buildCircle(double size) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey.withOpacity(.1),
      ),
    );
  }

  /// Label
  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  /// TextField
  Widget _buildTextField(
      TextEditingController controller,
      IconData icon, {
        bool obscureText = false,
        bool isPassword = false,
      }) {
    final vm = Get.find<LoginViewModel>();

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),

      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(color: Colors.black),

        decoration: InputDecoration(
          border: InputBorder.none,

          prefixIcon: Icon(icon, color: Colors.black54),

          /// 👁 Show Hide Password Icon
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(
              vm.isPasswordHidden.value
                  ? Icons.visibility_off
                  : Icons.visibility,
              color: Colors.black54,
            ),
            onPressed: vm.togglePassword,
          )
              : null,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}