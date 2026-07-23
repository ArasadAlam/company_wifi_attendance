import 'package:get/get.dart';
import 'geo_report_controller.dart';

class GeoReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GeoReportController>(
          () => GeoReportController(),
    );
  }
}