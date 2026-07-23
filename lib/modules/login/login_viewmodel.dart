import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';

class LoginViewModel extends GetxController {

  /// Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Password Hide / Show
  RxBool isPasswordHidden = true.obs;

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  /// Login Function
  void login() {

    /// Keyboard close
    FocusManager.instance.primaryFocus?.unfocus();

    final name = nameController.text.trim().toLowerCase();
    final password = passwordController.text.trim();

    /// Validation
    if (name.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill all fields",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    /// Login Logic
    if (name == "admin" && password == "123") {

      /// MASTER LOGIN
      Get.offAllNamed(AppRoutes.MASTER);

    } else if (name == "employee" && password == "123") {

      /// EMPLOYEE LOGIN
      Get.offAllNamed(AppRoutes.DASHBOARD);

    } else if (name == "leader" && password == "123") {

      /// LEADER LOGIN
      Get.offAllNamed(AppRoutes.DASHBOARD);

    } else if (name == "company" && password == "123") {

      /// COMPANY LOGIN
      Get.offAllNamed(AppRoutes.COMPANY);

    } else {

      Get.snackbar(
        "Login Failed",
        "Invalid Credentials",
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    /// Debug Print
    print("Name: $name");
    print("Password: $password");
  }

  /// Dispose Controllers
  @override
  void onClose() {
    nameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}