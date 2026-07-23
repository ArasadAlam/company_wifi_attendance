import 'package:get/get.dart';

import 'date_attendance_controller.dart';



class DateAttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DateWiseAttendanceController>(
          () => DateWiseAttendanceController(),
    );
  }
}