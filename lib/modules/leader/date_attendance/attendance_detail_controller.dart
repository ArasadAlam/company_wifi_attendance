import 'package:get/get.dart';
import '../../../app/data/models/attendance_model.dart';
import '../../../app/services/local_storage_service.dart';

class AttendanceDetailController extends GetxController {

  final LocalStorageService storage =
  LocalStorageService(storageKey: "leader_attendance");

  var filteredList = <AttendanceModel>[].obs;

  Future<void> loadFilteredData(String date, String status) async {
    final data = await storage.getAttendanceList();

    filteredList.value = data.where((item) {
      return item.date == date && item.status == status;
    }).toList();
  }
}