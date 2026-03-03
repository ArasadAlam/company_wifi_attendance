import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class MasterViewModel extends GetxController {

  void goToCreateEmployee() {
    Get.toNamed(AppRoutes.CREATE_EMPLOYEE);
  }

  void goToEmployeeList() {
    Get.toNamed(AppRoutes.EMPLOYEE_LIST);
  }
}