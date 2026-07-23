import 'package:get/get.dart';
import '../../routes/app_routes.dart';

class DashboardController extends GetxController {

  void goToEmployeeList() {
    Get.toNamed(AppRoutes.EMPLOYEE1_LIST);
  }

  void goToEmployeeAttendance() {
    Get.toNamed(AppRoutes.EMPLOYEE_ATTENDANCE);
  }

  void goToDateAttendance() {
    Get.toNamed(AppRoutes.DATE_ATTENDANCE);
  }

  void goToGeoReport() {
    Get.toNamed(AppRoutes.GEO_REPORT);
  }

  void goToSupport() {
    Get.toNamed(AppRoutes.SUPPORT);
  }
}