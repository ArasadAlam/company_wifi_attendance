import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../app/core/app_colors.dart';
import 'login_viewmodel.dart';

class LoginView extends GetView<LoginViewModel> {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Stack(
        children: [

          /// Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xff6A5AE0),
                  Color(0xffB36CFF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          /// Floating Circle Top
          Positioned(
            top: -80,
            right: -80,
            child: Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.08),
              ),
            ),
          ),

          /// Floating Circle Bottom
          Positioned(
            bottom: -100,
            left: -100,
            child: Container(
              height: 300,
              width: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.08),
              ),
            ),
          ),

          /// Main Content
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),

                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),

                    child: Container(
                      padding: const EdgeInsets.all(28),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.15),
                        borderRadius: BorderRadius.circular(30),

                        border: Border.all(
                          color: Colors.white.withOpacity(.2),
                        ),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [

                          /// Logo
                          const Icon(
                            Icons.auto_graph,
                            size: 70,
                            color: Colors.white,
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "MILLENIANCE",
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),

                          Text(
                            "THE FUTURE IS ON",
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.white70,
                              letterSpacing: 1.5,
                            ),
                          ),

                          const SizedBox(height: 35),

                          Text(
                            "Attendance\nTracker",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 26,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 40),

                          /// Name Label
                          _buildLabel("Name"),

                          const SizedBox(height: 8),

                          /// Name Field
                          _buildTextField(
                            controller.nameController,
                            Icons.person,
                          ),

                          const SizedBox(height: 20),

                          /// Password Label
                          _buildLabel("Password"),

                          const SizedBox(height: 8),

                          /// Password Field
                          _buildTextField(
                            controller.passwordController,
                            Icons.lock,
                            obscureText: true,
                          ),

                          const SizedBox(height: 50),

                          /// Login Button
                          GestureDetector(
                            onTap: controller.login,

                            child: Container(
                              width: 200,
                              height: 55,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),

                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xffFF9A9E),
                                    Color(0xffFAD0C4),
                                  ],
                                ),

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
                                    color: Colors.black87,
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

  /// Label
  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.white,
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
      }) {

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.2),
        borderRadius: BorderRadius.circular(14),
      ),

      child: TextField(
        controller: controller,
        obscureText: obscureText,

        style: const TextStyle(color: Colors.white),

        decoration: InputDecoration(
          border: InputBorder.none,

          prefixIcon: Icon(
            icon,
            color: Colors.white,
          ),

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}