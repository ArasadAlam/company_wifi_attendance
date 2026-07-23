import 'package:get/get.dart';

import 'employee_attendance_controller.dart';


class EmployeeAttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AttendanceController>(() => AttendanceController());
  }
}