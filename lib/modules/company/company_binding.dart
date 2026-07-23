import 'package:get/get.dart';

import 'company_controller.dart';



class CompanyAttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CompanyLeaderAttendanceController>(() => CompanyLeaderAttendanceController());
  }
}