import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';

class LoginViewModel extends GetxController {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void login() {

    final String name = nameController.text.trim().toLowerCase();
    final String password = passwordController.text.trim();

    if (name.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill all fields",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    /// ADMIN → MASTER DASHBOARD
    if (name == "admin" && password == "123") {
      Get.offAllNamed(AppRoutes.MASTER);
    }

    /// EMPLOYEE → EMPLOYEE HOME
    else if (name == "employee" && password == "123") {
      Get.offAllNamed(AppRoutes.EMPLOYEE);
    }

    /// LEADER → LEADER HOME
    else if (name == "leader" && password == "123") {
      Get.offAllNamed(AppRoutes.LEADER);
    }

    /// COMPANY ADMIN (Optional)
    else if (name == "company" && password == "123") {
      Get.offAllNamed(AppRoutes.COMPANY);
    }

    else if (name == "profile" && password == "123") {
      Get.offAllNamed(AppRoutes.EMPLOYEE_PROFILE);
    }

    // else if (name == "list" && password == "123") {
    //   Get.offAllNamed(AppRoutes.EMPLOYEE_LIST);
    // }

    else {
      Get.snackbar(
        "Login Failed",
        "Invalid Credentials",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}